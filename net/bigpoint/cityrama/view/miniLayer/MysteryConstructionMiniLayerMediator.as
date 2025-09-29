package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.model.FormulaProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.miniLayer.MiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.MysteryConstructionMiniLayer;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MysteryConstructionMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "MysteryConstructionMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "MysteryConstructionMiniLayerMediator";
      }
      
      private var _miniLayerProxy:MiniLayerProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _billboardObject:BillboardObject;
      
      private var _layerData:ConstructionMiniLayerVo;
      
      private var _configProxy:GameConfigProxy;
      
      private var _formulaProxy:FormulaProxy;
      
      private var _intervalId:uint;
      
      private var _intervalRunning:Boolean;
      
      private var _waitingForPhaseUpdate:Boolean = false;
      
      public function MysteryConstructionMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super(param1,param2);
            if(_loc3_ && Boolean(this))
            {
            }
            addr71:
            this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            §§goto(addr79);
         }
         this._miniLayerProxy = facade.retrieveProxy(MiniLayerProxy.NAME) as MiniLayerProxy;
         if(!_loc3_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(_loc3_ && Boolean(param1))
            {
            }
            addr79:
            return;
         }
         §§goto(addr71);
      }
      
      private function setLayerData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._layerData)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr42);
         }
         this.component.setData(this._layerData);
         addr42:
      }
      
      private function setListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().finishConstruction.addEventListener(MouseEvent.CLICK,this.onFinishConstruction);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_ || _loc1_)
                  {
                     §§pop().addEventListener(TimerBarComponent.EVENT_TIMER_UP,this.handleTimeUp);
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr70);
            }
            §§goto(addr65);
         }
         addr65:
         §§pop().addEventListener(Event.CLOSE,this.finalCall);
         addr70:
         this.component;
      }
      
      private function handleTimeUp(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopPropagation();
            if(!_loc2_)
            {
               this.finalCall();
            }
         }
      }
      
      private function onFinishConstruction(param1:MouseEvent) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:PhaseDTO = null;
         if(_loc8_ || _loc2_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(_loc8_ || Boolean(param1))
         {
            §§push(this._billboardObject);
            if(_loc8_ || Boolean(this))
            {
               §§push(§§pop());
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§push(§§pop());
                  if(_loc8_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§pop();
                           §§goto(addr155);
                        }
                        addr102:
                        §§pop();
                        if(_loc8_ || Boolean(_loc2_))
                        {
                        }
                        §§goto(addr148);
                        §§push(this._billboardObject);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        §§goto(addr102);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§goto(addr102);
                  }
                  addr155:
                  if(!_loc7_)
                  {
                     §§push(this._billboardObject);
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop().billboardObjectVo);
                        if(_loc8_)
                        {
                           §§push(§§pop());
                           if(_loc8_ || Boolean(_loc2_))
                           {
                           }
                        }
                        addr150:
                        §§push(§§pop().buildingDTO);
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop());
                        }
                        §§push(§§pop().id);
                        if(_loc8_)
                        {
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                     }
                     addr148:
                     §§goto(addr150);
                     §§push(§§pop().billboardObjectVo.buildingDTO);
                  }
                  for each(_loc4_ in this._billboardObject.billboardObjectVo.activePhases)
                  {
                     §§push(_loc4_.config);
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        addr214:
                        §§push(§§pop().phaseType);
                        if(!_loc7_)
                        {
                           §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                           if(_loc8_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc8_ || Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 addr217:
                                 if(§§pop())
                                 {
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       addr225:
                                       §§push(_loc4_.phaseId);
                                       if(!_loc7_)
                                       {
                                          §§push(§§pop());
                                       }
                                       _loc3_ = §§pop();
                                    }
                                 }
                                 continue;
                              }
                              §§pop();
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 §§push(_loc4_.config);
                              }
                              §§goto(addr225);
                           }
                           addr216:
                           §§goto(addr217);
                           §§push(§§pop() == §§pop());
                        }
                        §§goto(addr216);
                        §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                     }
                     §§goto(addr214);
                     §§push(§§pop().phaseType);
                  }
                  if(!_loc7_)
                  {
                     addr244:
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_BOOSTPHASE,{
                        "buildingId":_loc2_,
                        "phaseId":_loc3_,
                        "boost":true
                     });
                     if(_loc8_ || Boolean(param1))
                     {
                        this.finalCall();
                     }
                  }
                  return;
               }
               §§goto(addr244);
            }
            addr119:
            §§push(§§pop().billboardObjectVo);
            if(_loc8_)
            {
               §§goto(addr150);
            }
            §§goto(addr148);
         }
         §§push(this._billboardObject);
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            §§goto(addr119);
         }
         §§goto(addr148);
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.component);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§pop().finishConstruction.removeEventListener(MouseEvent.CLICK,this.onFinishConstruction);
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr75);
            }
            §§goto(addr53);
         }
         addr53:
         §§pop().removeEventListener(Event.CLOSE,this.finalCall);
         if(!(_loc3_ && _loc2_))
         {
            this.clearTimerCostInterval();
            if(_loc2_)
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
            }
         }
         addr75:
         this.component;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            RandomUtilities.removestackCall(this.updateLayerData);
            if(_loc2_)
            {
               this.component.finishConstruction.removeEventListener(MouseEvent.CLICK,this.onFinishConstruction);
               if(_loc2_ || Boolean(this))
               {
                  super.onRemove();
                  if(_loc1_)
                  {
                  }
               }
            }
            facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_CLOSED);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(param1 is BillboardObject)
            {
               if(_loc2_)
               {
                  this._billboardObject = BillboardObject(param1);
                  if(!(_loc3_ && _loc2_))
                  {
                     this._layerData = this._miniLayerProxy.getConstructionVo(this._billboardObject);
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr87:
                     this.setListener();
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr100:
                     facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_OPENED);
                  }
               }
               this.startTimerCostInterval();
               if(!_loc3_)
               {
                  §§goto(addr100);
               }
            }
            return;
         }
         this._layerData.realCurrencyCosts = this.formulaProxy.getInstantFinishCostForMysteryBuilding(this._billboardObject.billboardObjectVo.activePhases);
         if(_loc2_ || _loc2_)
         {
            this.setLayerData();
            if(_loc2_)
            {
               §§goto(addr87);
            }
         }
         §§goto(addr87);
      }
      
      public function get component() : MysteryConstructionMiniLayer
      {
         return super.viewComponent as MysteryConstructionMiniLayer;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.MYSTERY_BUILDING_STATE_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.MYSTERY_BUILDING_STATE_CHANGED);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(_loc3_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                        }
                     }
                     addr118:
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(_loc2_);
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                        addr122:
                        if(§§pop() === §§pop())
                        {
                           addr123:
                           §§push(2);
                           if(_loc3_ || Boolean(param1))
                           {
                              addr131:
                           }
                        }
                        else
                        {
                           §§push(3);
                        }
                     }
                  }
                  §§goto(addr136);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr136);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
               }
               §§goto(addr123);
            }
            §§goto(addr122);
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_)
         {
            §§goto(addr118);
         }
         else
         {
            §§goto(addr131);
         }
      }
      
      private function updateLayerData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._layerData = this._miniLayerProxy.getConstructionVo(this._billboardObject);
            if(_loc2_)
            {
               §§push(this._billboardObject.billboardObjectVo.isReadyForNextConstructionStep());
               if(!(_loc1_ && _loc1_))
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        this.finalCall();
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr124);
                  }
               }
               addr68:
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§push(this._layerData);
                     if(_loc2_)
                     {
                        §§push(§§pop().constructionStepEndTime);
                        if(!_loc1_)
                        {
                           §§push(§§pop() - this._layerData.constructionCurrentTime);
                           if(!_loc1_)
                           {
                              §§push(0);
                              if(!(_loc1_ && _loc1_))
                              {
                                 if(§§pop() <= §§pop())
                                 {
                                    if(_loc2_ || _loc1_)
                                    {
                                       this.finalCall();
                                       if(_loc2_)
                                       {
                                       }
                                       addr116:
                                    }
                                    else
                                    {
                                       §§goto(addr124);
                                    }
                                 }
                                 else
                                 {
                                    this.setLayerData();
                                    if(_loc2_)
                                    {
                                       §§goto(addr116);
                                    }
                                 }
                                 §§goto(addr133);
                              }
                           }
                           addr121:
                           if(§§pop() == §§pop())
                           {
                              if(_loc2_)
                              {
                                 §§goto(addr124);
                              }
                           }
                           else
                           {
                              this.setLayerData();
                           }
                        }
                     }
                     addr120:
                     §§goto(addr121);
                     §§push(0);
                  }
                  addr124:
                  this.finalCall();
                  if(_loc2_ || Boolean(this))
                  {
                     addr133:
                  }
                  return;
               }
               §§push(this._layerData);
               §§goto(addr120);
               §§push(§§pop().constructionStepLength);
            }
            return;
         }
         §§push(this._layerData);
         if(_loc2_)
         {
            §§goto(addr68);
            §§push(§§pop().hasStarted);
         }
         §§goto(addr68);
      }
      
      private function get formulaProxy() : FormulaProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._formulaProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._formulaProxy = facade.retrieveProxy(FormulaProxy.NAME) as FormulaProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._formulaProxy;
         return §§pop();
      }
      
      private function startTimerCostInterval() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(!this._intervalRunning)
            {
               if(!(_loc2_ && _loc1_))
               {
                  this._intervalRunning = true;
                  if(_loc1_)
                  {
                  }
               }
               this._intervalId = setInterval(this.setTimerCost,1000);
               if(_loc2_ && Boolean(this))
               {
               }
            }
            else
            {
               this.clearTimerCostInterval();
            }
            §§goto(addr66);
         }
         addr66:
      }
      
      private function clearTimerCostInterval() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._intervalRunning)
            {
               if(!(_loc2_ && _loc1_))
               {
                  clearInterval(this._intervalId);
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr41);
         }
         this._intervalRunning = false;
         addr41:
      }
      
      private function setTimerCost() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._layerData);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     this._layerData = this._miniLayerProxy.getConstructionVo(this._billboardObject);
                     if(_loc2_)
                     {
                     }
                  }
                  addr63:
                  this.setLayerData();
               }
               §§push(this._layerData);
            }
            §§pop().realCurrencyCosts = this.formulaProxy.getInstantFinishCostForMysteryBuilding(this._billboardObject.billboardObjectVo.activePhases);
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr63);
            }
         }
      }
   }
}

