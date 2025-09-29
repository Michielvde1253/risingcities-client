package net.bigpoint.cityrama.controller.citysquare
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.miniLayer.MiniLayerProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenCitysquareRequestNewEventCommand extends SimpleCommand
   {
      public function OpenCitysquareRequestNewEventCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:PopupSettingsVo = null;
         var _loc2_:MiniLayerProxy = facade.retrieveProxy(MiniLayerProxy.NAME) as MiniLayerProxy;
         var _loc3_:Number = param1.getBody() as Number;
         if(!_loc6_)
         {
            if(isNaN(_loc3_))
            {
            }
            §§goto(addr117);
         }
         _loc4_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
         _loc4_.modal = true;
         if(_loc5_ || Boolean(param1))
         {
            _loc4_.viewClass = QueryMiniLayer;
            if(_loc6_)
            {
            }
            _loc4_.data = _loc3_;
            §§goto(addr85);
         }
         _loc4_.mediatorClass = OpenCitysquareRequestNewEventMiniLayerMediator;
         if(_loc5_ || Boolean(this))
         {
            _loc4_.mediatorName = OpenCitysquareRequestNewEventMiniLayerMediator.NAME;
            if(_loc5_ || Boolean(param1))
            {
               §§goto(addr85);
            }
            addr85:
            if(!(_loc6_ && Boolean(param1)))
            {
               addr102:
               _loc4_.modal = true;
               if(_loc6_ && Boolean(param1))
               {
               }
               §§goto(addr117);
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc4_);
            addr117:
            return;
         }
         §§goto(addr102);
      }
   }
}

