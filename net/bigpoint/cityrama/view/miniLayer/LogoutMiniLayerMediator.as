package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.EventStreamProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class LogoutMiniLayerMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "LogoutMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "LogoutMiniLayerMediator";
      }
      
      public function LogoutMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         this.setLayerData();
         if(!_loc1_)
         {
            §§goto(addr29);
         }
         addr29:
         this.addListener();
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(!_loc3_)
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.logout","rcl.miniLayer.logout.title");
            if(!_loc3_)
            {
               _loc1_.layerText = LocaUtils.getString("rcl.miniLayer.logout","rcl.miniLayer.logout.flavour");
               if(!_loc3_)
               {
                  _loc1_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.logout","rcl.miniLayer.logout.buttonOk");
                  if(!_loc3_)
                  {
                     _loc1_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.logout","rcl.miniLayer.logout.buttonAbort");
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            this.component.data = _loc1_;
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ || Boolean(this))
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     addr77:
                     §§push(QueryMiniLayer.CONFIRM_CLICKED);
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop().addEventListener(§§pop(),this.onConfirmLogout);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(this.component);
                        }
                     }
                     §§pop().addEventListener(§§pop(),this.handleClose);
                  }
               }
            }
            §§goto(addr77);
            §§push(QueryMiniLayer.DENY_CLICKED);
         }
      }
      
      private function onConfirmLogout(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            EventStreamProxy(facade.retrieveProxy(EventStreamProxy.NAME)).onClientLogout();
            if(!(_loc3_ && _loc2_))
            {
               param1.stopPropagation();
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         sendNotification(ApplicationNotificationConstants.APPLICATION_LOGOUT);
         if(_loc2_ || _loc2_)
         {
            §§goto(addr51);
         }
         addr51:
         this.handleClose();
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(param1)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr40);
         }
         param1.stopPropagation();
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr40);
         }
         addr40:
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.removeListener();
            if(_loc2_)
            {
               super.onRemove();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr72:
                  §§pop().removeEventListener(QueryMiniLayer.DENY_CLICKED,this.handleClose);
               }
               §§goto(addr75);
            }
            §§push(QueryMiniLayer.CONFIRM_CLICKED);
            if(_loc1_ || _loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.onConfirmLogout);
               if(_loc1_)
               {
               }
               addr75:
               return;
            }
         }
         §§goto(addr72);
         §§push(this.component);
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
   }
}

