package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.*;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class NoPermissionsLeftMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "NoPermissionsLeftMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || NoPermissionsLeftMiniLayerMediator)
      {
         NAME = "NoPermissionsLeftMiniLayerMediator";
      }
      
      private var _data:BlueprintVo;
      
      private var _objectToBuildVo:IGameObjectVo;
      
      public function NoPermissionsLeftMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
            if(_loc3_)
            {
               §§push(this.component);
               if(_loc3_)
               {
                  §§pop().buyButton.addEventListener(MouseEvent.CLICK,this.handleButtonClick);
                  if(_loc4_ && Boolean(param2))
                  {
                  }
                  §§goto(addr52);
               }
               §§goto(addr47);
            }
         }
         addr47:
         §§pop().addEventListener(Event.CLOSE,this.finalCall);
         addr52:
         this.component;
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr45);
         }
         if(param1)
         {
            if(_loc3_)
            {
               §§goto(addr45);
            }
         }
         addr45:
         this.resetMode();
      }
      
      private function handleButtonClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FieldBuildProxy = null;
         if(_loc4_ || _loc3_)
         {
            if(this._data.userCanAfford)
            {
               if(!(_loc3_ && _loc3_))
               {
                  StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
                  if(_loc4_)
                  {
                  }
               }
            }
            else
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(!(_loc3_ && Boolean(param1)))
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
               }
            }
            §§goto(addr122);
         }
         _loc2_ = facade.retrieveProxy(FieldBuildProxy.NAME) as FieldBuildProxy;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            _loc2_.buildAndBuyPermission = true;
            if(_loc4_)
            {
            }
            addr102:
            this.finalCall();
            §§goto(addr104);
         }
         facade.sendNotification(ApplicationNotificationConstants.BUILD_GAMEOBJECT,{
            "obj":this._objectToBuildVo,
            "priceRC":this._data.priceRC
         });
         if(_loc4_)
         {
            facade.sendNotification(ApplicationNotificationConstants.BLUEPRINT_SELECTED,{
               "config":this._data.configObj,
               "buyPermission":false
            });
            if(_loc4_)
            {
            }
            addr104:
            addr122:
            return;
         }
         §§goto(addr102);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PlayerResourceProxy = null;
         var _loc3_:* = param1.getName();
         if(!(_loc5_ && Boolean(param1)))
         {
            §§goto(addr104);
         }
         §§push(0);
         if(_loc4_ || Boolean(_loc2_))
         {
         }
         addr104:
         if(ApplicationNotificationConstants.REALCURRENCY_CHANGED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               if(this._data)
               {
                  if(_loc4_ || Boolean(this))
                  {
                     _loc2_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                     if(_loc4_ || Boolean(this))
                     {
                        this._data.userRC = _loc2_.realCurrency;
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                     this.component.data = this._data;
                  }
                  break;
               }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_ || _loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().buyButton.removeEventListener(MouseEvent.CLICK,this.handleButtonClick);
            if(_loc2_ || _loc2_)
            {
               super.onRemove();
            }
         }
      }
      
      private function resetMode() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mode = ApplicationModeProxy.MODE_NORMAL;
         }
      }
      
      public function get component() : NoPermissionsLeftMiniLayer
      {
         return super.viewComponent as NoPermissionsLeftMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(Boolean(param1.blueprint));
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        §§goto(addr127);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     addr106:
                     §§pop();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr127);
                  }
               }
               addr113:
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this._objectToBuildVo = param1.vo as IGameObjectVo;
                  }
               }
               §§goto(addr127);
            }
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  this._data = param1.blueprint as BlueprintVo;
                  if(!(_loc3_ && _loc2_))
                  {
                     if(this._data)
                     {
                        if(!_loc3_)
                        {
                           this.component.data = this._data;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr127:
                  if(!_loc3_)
                  {
                     §§push(param1.blueprint is BlueprintVo);
                     if(_loc2_)
                     {
                     }
                     addr95:
                     §§push(§§pop());
                  }
                  return;
               }
            }
            §§push(Boolean(param1.vo));
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr95);
            }
            §§goto(addr106);
         }
         §§goto(addr113);
         §§push(param1.vo is IGameObjectVo);
      }
   }
}

