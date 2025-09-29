package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.miniLayer.MiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ConstructionMiniLayer;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ConstructionMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ConstructionMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ConstructionMiniLayerMediator";
      }
      
      private var _miniLayerProxy:MiniLayerProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _billboardObject:BillboardObject;
      
      private var _layerData:ConstructionMiniLayerVo;
      
      private var _configProxy:GameConfigProxy;
      
      private var _waitingForPhaseUpdate:Boolean = false;
      
      public function ConstructionMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         this._miniLayerProxy = facade.retrieveProxy(MiniLayerProxy.NAME) as MiniLayerProxy;
         if(_loc3_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         addr68:
      }
      
      private function setLayerData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            if(this._layerData)
            {
               if(!(_loc1_ && _loc1_))
               {
                  this.component.setData(this._layerData);
               }
            }
         }
      }
      
      private function setListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().startConstruction.addEventListener(MouseEvent.CLICK,this.onStartConstruction);
               if(!_loc1_)
               {
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§push(§§pop().ddButton);
                     if(_loc2_)
                     {
                        §§pop().addEventListener(MouseEvent.CLICK,this.onDDClicked);
                        if(!_loc1_)
                        {
                           §§push(this.component);
                           if(_loc1_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr92);
                     }
                     §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.onInstantMouseOut);
                     addr78:
                     if(_loc2_)
                     {
                        §§goto(addr92);
                     }
                     §§goto(addr103);
                  }
                  addr77:
                  §§goto(addr78);
                  §§push(§§pop().ddButton);
               }
            }
            §§push(§§pop().ddButton);
            if(_loc2_)
            {
               §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.onInstantMouseOver);
               if(_loc1_)
               {
               }
               addr92:
               §§push(this.component);
               if(!_loc1_)
               {
                  addr96:
                  §§pop().addEventListener(TimerBarComponent.EVENT_TIMER_UP,this.handleTimeUp);
                  §§goto(addr110);
               }
               §§pop().addEventListener(Event.CLOSE,this.finalCall);
               addr110:
               if(_loc2_)
               {
                  addr103:
                  §§push(this.component);
               }
               return;
            }
            §§goto(addr78);
         }
         §§push(this.component);
         if(_loc2_)
         {
            §§goto(addr77);
         }
         §§goto(addr96);
      }
      
      private function onInstantMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.component);
            if(!(_loc2_ && Boolean(param1)))
            {
               if(§§pop().ddButton.enabled)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  addr70:
                  this.component.startConstruction.visible = true;
                  addr68:
               }
               §§goto(addr73);
            }
            §§goto(addr58);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            addr58:
            §§pop().instantDDText.visible = false;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr68);
            }
            addr73:
            return;
         }
         §§goto(addr70);
      }
      
      private function onInstantMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.component);
            if(!_loc3_)
            {
               §§goto(addr62);
            }
            addr59:
            §§pop().instantDDText.visible = true;
            §§goto(addr62);
         }
         §§push(this.component);
         if(_loc2_ || Boolean(this))
         {
            §§pop().startConstruction.visible = false;
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr57);
            }
            addr62:
            if(§§pop().ddButton.enabled)
            {
               if(_loc2_)
               {
               }
               addr57:
               §§push(this.component);
            }
            return;
         }
         §§goto(addr59);
      }
      
      private function handleTimeUp(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr31);
         }
         this.finalCall();
         addr31:
      }
      
      private function onStartConstruction(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this._soundProxy);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().playButtonClick();
               if(_loc4_)
               {
               }
               addr46:
               §§push(this._soundProxy);
            }
            §§pop().playConstruction();
            var _loc2_:ConfigPhaseDTO = this._billboardObject.billboardObjectVo.informationFloaterPhase;
            §§goto(addr49);
         }
         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_CONSTRUCTIONPHASE_PROCESS,{
            "boost":false,
            "vo":this._billboardObject.billboardObjectVo
         });
         if(_loc4_)
         {
            §§goto(addr46);
         }
         addr49:
         if(!_loc3_)
         {
            this._billboardObject.invalidateInformationFloaterManager();
            if(!(_loc3_ && Boolean(param1)))
            {
               if(OptionsGlobalVariables.getInstance().showDropIcons)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     if(_loc2_ != null)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr121);
                     }
                  }
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.EVALUATE_DROPS,{
               "tO":this._billboardObject,
               "cP":_loc2_
            });
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr121);
         }
         this.finalCall();
         addr121:
      }
      
      private function onDDClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(this.component.ddButton.showPlus)
            {
               if(_loc3_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     addr62:
                     this._soundProxy.playConstruction();
                     if(_loc3_)
                     {
                        sendNotification(ApplicationNotificationConstants.INSTANT_FINISH_CONSTRUCTION_REQUEST,this._billboardObject.billboardObjectVo);
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            else
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(!_loc2_)
               {
                  §§goto(addr62);
               }
            }
            §§goto(addr78);
         }
         this.finalCall();
         addr78:
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(MouseEvent.CLICK,this.onStartConstruction);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(§§pop().ddButton);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop().removeEventListener(MouseEvent.CLICK,this.onDDClicked);
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(_loc3_)
                           {
                              §§push(§§pop().ddButton);
                              if(!_loc2_)
                              {
                                 §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.onInstantMouseOver);
                                 if(_loc3_)
                                 {
                                 }
                                 addr105:
                                 facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
                              }
                           }
                        }
                        §§push(this.component);
                        if(_loc3_)
                        {
                        }
                     }
                     addr72:
                     §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.onInstantMouseOut);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr105);
                  }
                  addr93:
                  §§pop().removeEventListener(Event.CLOSE,this.finalCall);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr105);
                  }
               }
               return;
            }
            §§goto(addr72);
            §§push(§§pop().ddButton);
         }
         §§goto(addr93);
         §§push(this.component);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            RandomUtilities.removestackCall(this.updateLayerData);
            if(!_loc1_)
            {
               §§push(this.component);
               if(_loc2_ || _loc2_)
               {
                  §§pop().removeEventListener(MouseEvent.CLICK,this.onStartConstruction);
                  if(_loc2_)
                  {
                     addr88:
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§push(§§pop().ddButton);
                        if(_loc2_)
                        {
                           §§pop().removeEventListener(MouseEvent.CLICK,this.onDDClicked);
                           if(_loc2_)
                           {
                              §§push(this.component);
                              if(_loc1_ && _loc1_)
                              {
                              }
                           }
                        }
                        §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.onInstantMouseOver);
                        addr71:
                        if(!_loc1_)
                        {
                           §§push(this.component);
                        }
                     }
                     §§pop().ddButton.removeEventListener(MouseEvent.MOUSE_OUT,this.onInstantMouseOut);
                     if(_loc2_)
                     {
                     }
                     facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_CLOSED);
                  }
                  §§goto(addr103);
               }
               §§push(§§pop().ddButton);
               if(!_loc1_)
               {
                  §§goto(addr71);
               }
               §§goto(addr88);
            }
         }
         super.onRemove();
         if(_loc2_)
         {
            §§goto(addr88);
         }
         addr103:
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(param1 is BillboardObject)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               this._layerData = this._miniLayerProxy.getConstructionVo(this._billboardObject);
               addr50:
               if(!(_loc3_ && Boolean(this)))
               {
                  addr71:
                  this.setLayerData();
                  if(_loc2_)
                  {
                     this.setListener();
                     if(_loc2_)
                     {
                     }
                  }
               }
               facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_OPENED);
            }
            return;
         }
         this._billboardObject = BillboardObject(param1);
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr50);
         }
         §§goto(addr71);
      }
      
      public function get component() : ConstructionMiniLayer
      {
         return super.viewComponent as ConstructionMiniLayer;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.BUILDING_CONSTRUCTION_STATE_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(_loc4_)
         {
            §§push(ApplicationNotificationConstants.BUILDING_CONSTRUCTION_STATE_CHANGED);
            if(_loc4_ || Boolean(this))
            {
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(0);
                        if(_loc3_ && Boolean(this))
                        {
                           addr148:
                        }
                     }
                     §§goto(addr161);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                        }
                        addr125:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(2);
                              if(_loc4_ || _loc3_)
                              {
                                 §§goto(addr148);
                              }
                              else
                              {
                                 addr156:
                              }
                           }
                           §§goto(addr161);
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                        }
                     }
                  }
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(1);
                     if(_loc3_)
                     {
                        §§goto(addr156);
                     }
                  }
                  §§goto(addr161);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED);
                  if(_loc4_)
                  {
                     §§push(_loc2_);
                     if(!_loc3_)
                     {
                        §§goto(addr125);
                     }
                     §§goto(addr152);
                  }
               }
            }
            addr152:
            if(§§pop() !== §§pop())
            {
               §§push(4);
            }
            addr161:
            switch(§§pop())
            {
               case 0:
                  this._waitingForPhaseUpdate = false;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     RandomUtilities.addstackCall(this.updateLayerData);
                     if(_loc4_ || _loc3_)
                     {
                        break;
                     }
                  }
                  addr55:
                  break;
               case 1:
               case 2:
               case 3:
                  if(!this._waitingForPhaseUpdate)
                  {
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        RandomUtilities.addstackCall(this.updateLayerData);
                        if(_loc3_)
                        {
                        }
                     }
                     break;
                  }
                  §§goto(addr55);
            }
            return;
            §§push(_loc2_);
         }
         §§push(3);
         if(_loc4_)
         {
            §§goto(addr156);
         }
         §§goto(addr161);
      }
      
      private function updateLayerData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this._layerData = this._miniLayerProxy.getConstructionVo(this._billboardObject);
            if(_loc2_ && Boolean(this))
            {
            }
            addr119:
            return;
            addr99:
         }
         §§push(this._layerData);
         if(_loc1_ || _loc2_)
         {
            if(§§pop().hasStarted)
            {
               if(!_loc2_)
               {
                  §§push(this._layerData);
                  if(_loc1_)
                  {
                  }
                  addr103:
                  if(§§pop() == 0)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr112:
                        this.finalCall();
                        if(_loc1_)
                        {
                        }
                     }
                     addr116:
                  }
                  else
                  {
                     this.setLayerData();
                  }
                  §§goto(addr119);
               }
               addr78:
               this.finalCall();
               if(_loc1_)
               {
                  §§goto(addr99);
               }
               else
               {
                  §§goto(addr116);
               }
            }
            else
            {
               §§push(this._layerData);
            }
            §§goto(addr103);
            §§push(§§pop().constructionStepLength);
         }
         §§push(§§pop().constructionStepEndTime);
         if(_loc1_ || _loc2_)
         {
            §§push(§§pop() - this._layerData.constructionCurrentTime);
            if(!_loc2_)
            {
               §§push(0);
               if(_loc1_)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(_loc1_)
                     {
                        §§goto(addr78);
                     }
                     §§goto(addr116);
                  }
                  else
                  {
                     this.setLayerData();
                     if(_loc2_ && Boolean(this))
                     {
                        §§goto(addr112);
                     }
                  }
               }
               §§goto(addr119);
            }
         }
         §§goto(addr103);
      }
   }
}

