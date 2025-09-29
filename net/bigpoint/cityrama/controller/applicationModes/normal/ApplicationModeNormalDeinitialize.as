package net.bigpoint.cityrama.controller.applicationModes.normal
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ApplicationModeNormalDeinitialize extends SimpleCommand
   {
      public function ApplicationModeNormalDeinitialize()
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
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PlayfieldInteractiveProxy = facade.retrieveProxy(PlayfieldInteractiveProxy.NAME) as PlayfieldInteractiveProxy;
         var _loc3_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         if(!_loc5_)
         {
            if(_loc2_.oldClickObject != null)
            {
               if(_loc4_)
               {
                  if(_loc3_.isBaseViewEnabled)
                  {
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        _loc3_.changeBaseViewForSingleBillboard(BillboardObject(_loc2_.oldClickObject));
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr101);
                  }
                  _loc2_.oldClickObject = null;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr101);
               }
            }
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK);
            if(_loc4_)
            {
               facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER);
               if(_loc4_ || Boolean(param1))
               {
               }
               addr97:
               facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK_EMERGENCY);
            }
            §§goto(addr101);
         }
         facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT);
         if(_loc4_)
         {
            §§goto(addr97);
         }
         addr101:
      }
   }
}

