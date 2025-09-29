package net.bigpoint.cityrama.controller.applicationModes.normal
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ActivatorFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveRollOverForNormalCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveRollOverForNormalCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc5_:BillboardObject = null;
         var _loc6_:BoulderFieldObject = null;
         var _loc2_:Boolean = param1.getBody() as Boolean;
         var _loc3_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         var _loc4_:FieldInfoLayerProxy = FieldInfoLayerProxy(facade.retrieveProxy(FieldInfoLayerProxy.NAME));
         if(_loc8_)
         {
            §§push(_loc3_.rollOverObject);
            if(!_loc7_)
            {
               §§push(§§pop() is ClientFieldObject);
               if(_loc8_)
               {
                  addr111:
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        §§push(_loc3_.rollOverObject);
                        if(_loc8_)
                        {
                           §§push((§§pop() as ClientFieldObject).fieldMatrixObject3dVo is PlayfieldSwitchFieldObjectVo);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc3_.rollOverObject);
                                    if(_loc7_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        §§goto(addr127);
                     }
                     addr125:
                     addr127:
                     _loc5_ = §§pop() as BillboardObject;
                     §§push(_loc5_ is BoulderFieldObject);
                     if(!_loc7_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              _loc6_ = _loc5_ as BoulderFieldObject;
                              _loc6_.invalidateHighlightManager(ApplicationModeProxy.MODE_DESTROY);
                              if(!_loc7_)
                              {
                                 sendNotification(ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR,ApplicationModeProxy.MODE_DESTROY);
                                 if(_loc8_ || _loc2_)
                                 {
                                    if(!_loc2_)
                                    {
                                       if(_loc8_)
                                       {
                                       }
                                    }
                                 }
                                 addr177:
                              }
                              _loc4_.interactiveObject = _loc6_ as IInteraction;
                              §§goto(addr177);
                           }
                           else
                           {
                              addr185:
                              §§push(_loc2_);
                              if(_loc7_ && Boolean(this))
                              {
                              }
                              addr224:
                              if(§§pop())
                              {
                                 if(_loc7_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr245);
                        }
                        else
                        {
                           _loc3_.rollOverObject.invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL);
                           if(_loc8_)
                           {
                              §§goto(addr185);
                           }
                        }
                        §§goto(addr227);
                     }
                     if(!§§pop())
                     {
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(_loc5_ is ActivatorFieldObject);
                           if(!_loc7_)
                           {
                              if(§§pop())
                              {
                                 if(_loc8_ || Boolean(this))
                                 {
                                 }
                                 addr227:
                                 _loc4_.interactiveObject = _loc5_ as IInteraction;
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    §§goto(addr185);
                                 }
                                 §§goto(addr245);
                              }
                              else
                              {
                                 _loc4_.interactiveObject = _loc5_ as IInteraction;
                              }
                           }
                           §§goto(addr224);
                        }
                        §§goto(addr185);
                        §§push(_loc5_ is TownHallFieldObject);
                     }
                     addr245:
                     return;
                     §§push(_loc3_.rollOverObject);
                  }
                  §§push(_loc3_.rollOverObject);
                  if(!_loc7_)
                  {
                     §§push(§§pop() is BillboardObject);
                  }
                  §§goto(addr127);
               }
               if(§§pop())
               {
                  §§goto(addr125);
               }
               §§goto(addr245);
            }
            §§pop().invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL);
            if(!(_loc8_ || Boolean(_loc3_)))
            {
               §§goto(addr111);
            }
         }
      }
   }
}

