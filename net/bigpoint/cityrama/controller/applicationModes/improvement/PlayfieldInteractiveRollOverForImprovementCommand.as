package net.bigpoint.cityrama.controller.applicationModes.improvement
{
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IImprovable;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveRollOverForImprovementCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveRollOverForImprovementCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Boolean = param1.getBody() as Boolean;
         var _loc3_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         var _loc4_:FieldInfoLayerProxy = FieldInfoLayerProxy(facade.retrieveProxy(FieldInfoLayerProxy.NAME));
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(_loc3_.rollOverObject);
            if(!_loc6_)
            {
               §§push(§§pop() is BillboardObject);
               if(_loc5_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(_loc3_.rollOverObject);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§push((§§pop() as BillboardObject).billboardObjectVo);
                           if(!(_loc6_ && _loc2_))
                           {
                              §§push(§§pop() is IImprovable);
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                                 if(_loc5_ || _loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          §§pop();
                                          if(_loc5_)
                                          {
                                             §§push(_loc3_.rollOverObject);
                                             if(!_loc6_)
                                             {
                                                §§push((§§pop() as BillboardObject).billboardObjectVo);
                                                if(!_loc6_)
                                                {
                                                   addr234:
                                                   §§push(§§pop().isUnderConstruction());
                                                   if(!_loc6_)
                                                   {
                                                      §§push(!§§pop());
                                                      if(_loc5_ || _loc2_)
                                                      {
                                                      }
                                                      addr173:
                                                      §§push(!§§pop());
                                                      if(_loc5_ || Boolean(param1))
                                                      {
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            §§push(_loc3_.rollOverObject);
                                                         }
                                                      }
                                                   }
                                                   if(!§§pop())
                                                   {
                                                      if(_loc6_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                                addr165:
                                                §§push(§§pop().hasEmergency());
                                                if(!(_loc6_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr173);
                                                }
                                                §§goto(addr234);
                                             }
                                             addr228:
                                             §§pop().invalidateHighlightManager(ApplicationModeProxy.MODE_IMPROVEMENT);
                                             if(_loc6_)
                                             {
                                             }
                                          }
                                          _loc4_.interactiveObject = _loc3_.rollOverObject;
                                       }
                                       addr181:
                                       §§push(§§pop());
                                    }
                                    §§push(§§pop());
                                    if(!(_loc6_ && _loc2_))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc5_ || _loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr181);
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       §§pop();
                                       if(_loc5_ || Boolean(this))
                                       {
                                       }
                                    }
                                    §§goto(addr234);
                                 }
                                 §§goto(addr173);
                              }
                              §§pop();
                              if(_loc5_ || _loc2_)
                              {
                                 §§push(_loc3_.rollOverObject);
                                 if(_loc5_)
                                 {
                                 }
                                 §§goto(addr228);
                              }
                           }
                           addr200:
                           §§push(§§pop().isConnectedToStreet);
                           if(_loc6_ && Boolean(this))
                           {
                           }
                           §§goto(addr173);
                        }
                        addr197:
                        §§goto(addr200);
                        §§push((§§pop() as BillboardObject).billboardObjectVo);
                     }
                     §§push(_loc3_.rollOverObject);
                     if(!_loc6_)
                     {
                        §§goto(addr197);
                     }
                     §§goto(addr228);
                  }
                  return;
               }
               §§push(§§pop());
               if(_loc5_)
               {
                  §§goto(addr173);
               }
               §§goto(addr234);
            }
            §§push((§§pop() as BillboardObject).billboardObjectVo);
            if(!_loc6_)
            {
               §§goto(addr165);
            }
            §§goto(addr200);
         }
         §§goto(addr234);
         §§push(_loc2_);
      }
   }
}

