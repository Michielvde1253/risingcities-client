package net.bigpoint.cityrama.controller.cityTreasury
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryMediator;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenCityTreasuryCommand extends SimpleCommand implements ICommand
   {
      public function OpenCityTreasuryCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:CityTreasuryMediator = null;
         var _loc5_:PopupSettingsVo = null;
         var _loc2_:Object = param1.getBody() as Object;
         if(_loc6_ || Boolean(this))
         {
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         _loc2_ = new Object();
         addr38:
         var _loc3_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         if(_loc6_ || Boolean(this))
         {
            _loc3_.isUpsellRunning();
            if(_loc6_)
            {
            }
            §§goto(addr69);
         }
         if(facade.hasMediator(CityTreasuryMediator.NAME))
         {
            §§goto(addr69);
         }
         else
         {
            _loc5_ = new PopupSettingsVo(PopupSettingsVo.FEATURE_POPUP);
            _loc5_.modal = true;
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               _loc5_.viewClass = CityTreasuryLayer;
               if(!(_loc7_ && Boolean(param1)))
               {
                  _loc5_.mediatorClass = CityTreasuryMediator;
                  if(_loc7_)
                  {
                  }
                  addr125:
                  _loc5_.data = _loc2_;
                  if(_loc7_)
                  {
                  }
               }
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc5_);
            }
            _loc5_.mediatorName = CityTreasuryMediator.NAME;
            if(_loc6_)
            {
               §§goto(addr125);
            }
         }
         addr69:
         _loc4_ = facade.retrieveMediator(CityTreasuryMediator.NAME) as CityTreasuryMediator;
         _loc4_.updateData(_loc2_);
      }
   }
}

