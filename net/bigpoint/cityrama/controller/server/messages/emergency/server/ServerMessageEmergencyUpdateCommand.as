package net.bigpoint.cityrama.controller.server.messages.emergency.server
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyTV.EmergencyTVProxy;
   import net.bigpoint.cityrama.model.emergencyTV.vo.EmergencyTVVo;
   import net.bigpoint.cityrama.model.emergencyTV.vo.TVShowVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.emergencyTV.EmergencyTVMediator;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageEmergencyUpdateCommand extends SimpleCommand implements ICommand
   {
      private var _building:BillboardObject;
      
      private var _tvData:EmergencyTVVo;
      
      private var _tvMediator:EmergencyTVMediator;
      
      private var _emergencyLayerProxy:EmergencyLayerProxy;
      
      public function ServerMessageEmergencyUpdateCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:EmergencyDTO = null;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc4_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         var _loc5_:EmergencyProxy = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
         if(!_loc7_)
         {
            this._emergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
            if(_loc8_ || Boolean(param1))
            {
               this._building = _loc3_.getBillboardById(_loc2_.json.bid);
               if(_loc8_)
               {
               }
            }
            if(!this._building)
            {
            }
            §§goto(addr424);
         }
         _loc6_ = ConfigFactory.buildEmergencyDTO(_loc2_.json.e);
         if(_loc8_)
         {
            §§push(this._building);
            if(_loc8_)
            {
               §§pop().billboardObjectVo.buildingDTO.emergencyDTO = _loc6_;
               if(_loc8_)
               {
                  if(_loc6_)
                  {
                     if(!_loc7_)
                     {
                        this._tvMediator = facade.retrieveMediator(EmergencyTVMediator.NAME) as EmergencyTVMediator;
                        if(!_loc7_)
                        {
                           _loc5_.currentEmergency = _loc6_;
                           if(!_loc7_)
                           {
                              §§push(_loc6_.status);
                              if(!_loc7_)
                              {
                                 §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                                 if(_loc8_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc8_)
                                       {
                                       }
                                       addr421:
                                       §§push(this._building);
                                    }
                                    else
                                    {
                                       §§push(_loc6_.status);
                                       if(_loc8_)
                                       {
                                       }
                                       addr284:
                                       if(§§pop() == EmergencyConstants.EMERGENCY_STATUS_FAIL)
                                       {
                                          if(!_loc7_)
                                          {
                                             §§push(this._tvMediator);
                                             if(!_loc7_)
                                             {
                                                §§pop().setTVData(new EmergencyTVVo(false));
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                   this._tvData = EmergencyTVProxy.getEmergencyTVVo(_loc6_.config.locaId,_loc6_.config.mainDepeartment,_loc6_.config.gfxId,TVShowVo.FAIL,this._building.billboardObjectVo.buildingDTO.id);
                                                   if(_loc8_ || Boolean(param1))
                                                   {
                                                      §§push(_loc6_.endTime);
                                                      §§push(_loc4_.currentTimeStamp);
                                                      if(_loc8_)
                                                      {
                                                         §§push(§§pop() + 500);
                                                      }
                                                      if(§§pop() < §§pop())
                                                      {
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                            sendNotification(MiniLayerConstants.OPEN_MINI_EMERGENCY_TIMEUP,_loc6_);
                                                            addr392:
                                                            if(_loc8_ || Boolean(param1))
                                                            {
                                                               §§push(this._tvMediator);
                                                            }
                                                            this._emergencyLayerProxy.removeEmergencyInfo(this._building.billboardObjectVo.buildingDTO.id);
                                                            if(_loc8_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr421);
                                                      }
                                                      else
                                                      {
                                                         this.startEmergencyProgress();
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                addr381:
                                                sendNotification(ApplicationNotificationConstants.EMERGENCY_END);
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr392);
                                                }
                                                §§goto(addr421);
                                             }
                                             addr361:
                                             §§pop().setTVData(this._tvData);
                                             if(_loc7_ && Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr392);
                                          }
                                       }
                                    }
                                    addr409:
                                    §§push(this._building);
                                    if(_loc8_)
                                    {
                                       §§pop().invalidateAnimationSlotManager();
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          §§goto(addr421);
                                       }
                                    }
                                 }
                                 addr164:
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc7_ && Boolean(param1))
                                    {
                                    }
                                    addr234:
                                    §§push(this._tvMediator);
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       addr243:
                                       §§pop().setTVData(new EmergencyTVVo(false));
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          this._tvData = EmergencyTVProxy.getEmergencyTVVo(_loc6_.config.locaId,_loc6_.config.mainDepeartment,_loc6_.config.gfxId,TVShowVo.SUCCESS,this._building.billboardObjectVo.buildingDTO.id);
                                          if(_loc8_ || Boolean(_loc2_))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr361);
                                    }
                                    §§goto(addr421);
                                 }
                                 else
                                 {
                                    §§goto(addr284);
                                    §§push(_loc6_.status);
                                 }
                                 §§goto(addr409);
                              }
                              §§push(EmergencyConstants.EMERGENCY_STATUS_SUCCESS);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§goto(addr164);
                              }
                              §§goto(addr284);
                           }
                        }
                        this.startEmergencyProgress();
                        if(_loc8_)
                        {
                           sendNotification(ApplicationNotificationConstants.EMERGENCY_END);
                           if(_loc7_)
                           {
                           }
                           §§goto(addr392);
                        }
                        §§goto(addr234);
                     }
                     §§push(this._emergencyLayerProxy);
                     if(_loc8_)
                     {
                        §§push(this._building);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           §§push(§§pop().billboardObjectVo);
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              §§push(§§pop().buildingDTO);
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop().id);
                                 if(_loc8_ || Boolean(this))
                                 {
                                    §§pop().removeEmergencyInfo(§§pop());
                                    if(!(_loc7_ && Boolean(param1)))
                                    {
                                       §§goto(addr234);
                                    }
                                    §§goto(addr409);
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr392);
                  }
                  §§goto(addr424);
               }
               §§goto(addr381);
            }
            §§pop().invalidateIconStateManager();
            addr424:
            return;
         }
         §§push(this._tvMediator);
         if(!_loc7_)
         {
            §§pop().setTVData(EmergencyTVProxy.getEmergencyTVVo(_loc6_.config.locaId,_loc6_.config.mainDepeartment,_loc6_.config.gfxId,TVShowVo.START,this._building.billboardObjectVo.buildingDTO.id));
            if(_loc7_)
            {
            }
         }
         else
         {
            §§goto(addr243);
         }
         §§goto(addr409);
      }
      
      private function startEmergencyProgress() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._building);
            if(!(_loc2_ && Boolean(this)))
            {
               addr58:
               §§push(§§pop().billboardObjectVo);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop().emergencyInProgress = true;
                  if(_loc1_ || _loc2_)
                  {
                     §§push(this._building);
                  }
               }
               §§pop().addEventListener(BillboardObjectVo.EMERGENCY_PROGRESS_CHANGED,this.onProgressChanged);
            }
            §§goto(addr58);
            §§push(§§pop().billboardObjectVo);
         }
      }
      
      private function onProgressChanged(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(this._building);
            if(!_loc2_)
            {
               §§pop().billboardObjectVo.removeEventListener(BillboardObjectVo.EMERGENCY_PROGRESS_CHANGED,this.onProgressChanged);
               if(_loc3_ || Boolean(param1))
               {
                  §§push(this._building);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr64:
                  §§pop().invalidateIconStateManager();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr114);
               }
               §§push(Boolean(this._tvData));
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr101:
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        addr111:
                        this._tvMediator.setTVData(this._tvData);
                     }
                  }
                  §§goto(addr114);
               }
               §§pop();
               if(_loc3_)
               {
               }
               addr114:
               return;
            }
            §§pop().invalidateAnimationSlotManager();
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr64);
               §§push(this._building);
            }
         }
         §§push(this._tvMediator);
         if(!_loc2_)
         {
            §§goto(addr101);
            §§push(§§pop());
         }
         §§goto(addr111);
      }
   }
}

