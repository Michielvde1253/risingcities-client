package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BoulderClickedCommand extends SimpleCommand implements ICommand
   {
      public function BoulderClickedCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:PlayerResourceProxy = null;
         var _loc4_:SoundProxy = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc2_:BoulderFieldObject = param1.getBody() as BoulderFieldObject;
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            §§push(Boolean(_loc2_));
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§pop();
                     if(_loc6_ || Boolean(this))
                     {
                     }
                     addr58:
                     _loc3_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                     _loc4_ = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                     if(!_loc7_)
                     {
                        if(_loc3_.ingameCurrency >= _loc2_.boulderObjectVo.demolitionCosts)
                        {
                           if(_loc6_)
                           {
                           }
                           addr98:
                           _loc2_.billboardObjectVo.userInteractionLocked = true;
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              addr109:
                              §§push(_loc2_.boulderObjectVo);
                              if(_loc6_ || Boolean(param1))
                              {
                                 addr157:
                                 if(§§pop().configPlayfieldItemVo.destructionPhases.length)
                                 {
                                    if(_loc6_)
                                    {
                                       §§push(_loc2_.boulderObjectVo);
                                    }
                                 }
                                 sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BOULDER_PROCESSPHASE,_loc2_.boulderObjectVo);
                                 if(_loc7_ && Boolean(this))
                                 {
                                    addr189:
                                    sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                 }
                              }
                              _loc5_ = §§pop().configPlayfieldItemVo.destructionPhases[0];
                              if(_loc5_)
                              {
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(_loc2_.boulderObjectVo);
                                    if(!_loc7_)
                                    {
                                       §§pop().informationFloaterPhase = _loc5_;
                                       addr155:
                                       if(!_loc7_)
                                       {
                                          §§push(_loc2_.boulderObjectVo);
                                       }
                                       _loc2_.invalidateInformationFloaterManager();
                                    }
                                    §§pop().phaseJustStarted = true;
                                    if(_loc6_)
                                    {
                                       §§goto(addr155);
                                    }
                                 }
                              }
                              §§goto(addr157);
                           }
                        }
                        else
                        {
                           _loc2_.billboardObjectVo.userInteractionLocked = false;
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§goto(addr189);
                           }
                        }
                        §§goto(addr195);
                     }
                     _loc4_.playBoulderDemolition(_loc2_.boulderObjectVo.boulderType);
                     if(_loc6_)
                     {
                        §§goto(addr98);
                     }
                     §§goto(addr109);
                  }
               }
               §§goto(addr57);
            }
            addr56:
            addr57:
            if(§§pop())
            {
               §§goto(addr58);
            }
            addr195:
            return;
            §§push(!§§pop());
         }
         §§push(_loc2_.boulderObjectVo.isInDemolitionMode);
         if(_loc6_)
         {
            §§goto(addr56);
         }
         §§goto(addr57);
      }
   }
}

