package com.example.foxtaming;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.player.UseEntityCallback;
import net.minecraft.entity.passive.FoxEntity;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.Items;
import net.minecraft.sound.SoundEvents;
import net.minecraft.util.ActionResult;
import net.minecraft.util.Hand;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.UUID;

public class FoxTamingMod implements ModInitializer {
    public static final String MOD_ID = "foxtaming";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        LOGGER.info("Fox Taming Mod inicializado!");
        
        // Registra o evento de uso de entidade para domar raposas
        UseEntityCallback.EVENT.register((player, world, hand, entity, hitResult) -> {
            if (entity instanceof FoxEntity fox && !world.isClient) {
                return handleFoxInteraction(player, fox, hand);
            }
            return ActionResult.PASS;
        });
    }

    private ActionResult handleFoxInteraction(PlayerEntity player, FoxEntity fox, Hand hand) {
        var stack = player.getStackInHand(hand);
        
        // Verifica se a raposa já está domada
        UUID ownerId = fox.getOwnerUuid();
        boolean isTamed = ownerId != null;
        
        // Se a raposa não está domada e o jogador está segurando bagas doces
        if (!isTamed && stack.isOf(Items.SWEET_BERRIES)) {
            // Chance de 33% de domar (similar aos lobos)
            if (player.getRandom().nextInt(3) == 0) {
                // Doma a raposa
                fox.setOwner(player);
                fox.setTamed(true, true);
                
                // Efeitos visuais e sonoros
                fox.getWorld().sendEntityStatus(fox, (byte) 7); // Corações
                fox.playSound(SoundEvents.ENTITY_FOX_AMBIENT, 1.0F, 1.0F);
                
                // Consome a baga se não estiver em criativo
                if (!player.getAbilities().creativeMode) {
                    stack.decrement(1);
                }
                
                return ActionResult.SUCCESS;
            } else {
                // Falhou em domar, mas ainda consome a baga
                if (!player.getAbilities().creativeMode) {
                    stack.decrement(1);
                }
                // Efeitos de fumaça
                fox.getWorld().sendEntityStatus(fox, (byte) 6);
                return ActionResult.CONSUME;
            }
        }
        
        // Se a raposa já está domada e pertence ao jogador
        if (isTamed && ownerId.equals(player.getUuid())) {
            // Clique com a mão vazia faz a raposa sentar/levantar
            if (stack.isEmpty()) {
                boolean sitting = fox.isSitting();
                fox.setSitting(!sitting);
                fox.playSound(SoundEvents.ENTITY_FOX_AMBIENT, 1.0F, 1.0F);
                return ActionResult.SUCCESS;
            }
            
            // Bagas doces curam a raposa
            if (stack.isOf(Items.SWEET_BERRIES)) {
                if (fox.getHealth() < fox.getMaxHealth()) {
                    fox.heal(2.0F);
                    fox.getWorld().sendEntityStatus(fox, (byte) 7);
                    
                    if (!player.getAbilities().creativeMode) {
                        stack.decrement(1);
                    }
                    return ActionResult.SUCCESS;
                }
            }
        }
        
        return ActionResult.PASS;
    }
}
