package net.bigpoint.cityrama.controller.cityTreasury
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryMediator;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenCurrencyPurchaseCommand extends SimpleCommand implements ICommand
   {
      public function OpenCurrencyPurchaseCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc6_:CityTreasuryMediator = null;
         var _loc7_:PopupSettingsVo = null;
         var _loc2_:String = param1.getBody() as String;
         var _loc3_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc2_));
         if(_loc9_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         var _loc5_:Object = {
            "index":CityTreasuryTabProxy.CURRENCY_TAB_INDEX,
            "cat":_loc4_
         };
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(!facade.hasMediator(CityTreasuryMediator.NAME))
            {
               _loc7_ = new PopupSettingsVo(PopupSettingsVo.FEATURE_POPUP);
               _loc7_.modal = true;
               if(_loc9_)
               {
                  _loc7_.viewClass = CityTreasuryLayer;
                  if(_loc9_ || Boolean(param1))
                  {
                     _loc7_.mediatorClass = CityTreasuryMediator;
                     if(_loc8_ && Boolean(param1))
                     {
                     }
                     addr131:
                     _loc7_.noModeReset = true;
                     if(_loc9_)
                     {
                        _loc7_.data = _loc5_;
                        if(_loc8_ && Boolean(_loc3_))
                        {
                        }
                     }
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc7_);
                  }
                  _loc7_.mediatorName = CityTreasuryMediator.NAME;
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     §§goto(addr131);
                  }
               }
            }
            §§goto(addr151);
         }
         _loc6_ = facade.retrieveMediator(CityTreasuryMediator.NAME) as CityTreasuryMediator;
         _loc6_.updateData(_loc5_);
         addr151:
      }
   }
}

