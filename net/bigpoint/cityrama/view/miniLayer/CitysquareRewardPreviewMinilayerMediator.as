package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareRewardPreviewVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.CitysquareRewardPreviewMinilayer;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitysquareRewardPreviewMinilayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CitysquareRewardPreviewMinilayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "CitysquareRewardPreviewMinilayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      public function CitysquareRewardPreviewMinilayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr69);
         }
         §§push(this.component);
         if(!(_loc4_ && Boolean(this)))
         {
            §§pop().addEventListener(Event.CLOSE,this.handleClose);
            if(_loc3_ || Boolean(param2))
            {
               §§push(this.component);
            }
            §§goto(addr69);
         }
         §§pop().okButton.addEventListener(MouseEvent.CLICK,this.handleClose);
         addr69:
      }
      
      private function handleClose(param1:* = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._soundProxy.playButtonClick();
            if(!_loc3_)
            {
               §§push(this.component);
               if(!_loc3_)
               {
                  §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr61:
                  §§push(this.component);
                  if(_loc2_ || param1)
                  {
                  }
                  addr95:
                  §§pop().removeEventListener(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this.component_ITEM_OVERHandler);
                  addr98:
                  return;
                  addr93:
               }
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!_loc3_)
               {
                  §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr95);
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr61);
            }
         }
         §§goto(addr93);
         §§push(this.component);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(!(_loc1_ && _loc1_))
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§push(this.component);
            if(_loc2_ || _loc1_)
            {
               addr91:
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(!_loc1_)
                  {
                     §§push(this.component);
                  }
               }
               §§pop().addEventListener(§§pop(),this.component_ITEM_OVERHandler);
            }
            §§goto(addr91);
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param1.getName());
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Object = param1.getBody();
         var _loc4_:* = _loc2_;
         switch(0)
         {
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.component.setData(param1 as CitySquareRewardPreviewVo);
         }
      }
      
      public function get component() : CitysquareRewardPreviewMinilayer
      {
         return super.viewComponent as CitysquareRewardPreviewMinilayer;
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(_loc4_)
         {
            _loc3_.x += param1.target.width / 2;
            if(!(_loc5_ && _loc2_))
            {
               sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":0,
                  "pt":_loc3_,
                  "type":param1.callerType
               },NAME);
            }
         }
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
   }
}

