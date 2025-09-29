package net.bigpoint.cityrama.controller.applicationModes.destroy
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.FieldDeleteProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.miniLayer.DemolitionQueryMiniLayerMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ApplicationModeDestroyDeinitializeCommand extends SimpleCommand
   {
      public function ApplicationModeDestroyDeinitializeCommand()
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
         var _loc3_:PlayfieldSwitchFieldObject = null;
         if(!_loc7_)
         {
            facade.removeProxy(FieldDeleteProxy.NAME);
            if(!(_loc7_ && Boolean(this)))
            {
               facade.removeCommand(ApplicationNotificationConstants.FIELD_CLICK);
               if(_loc6_ || Boolean(_loc3_))
               {
               }
            }
            §§goto(addr51);
         }
         facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK);
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            addr51:
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER);
            if(_loc6_ || Boolean(param1))
            {
               facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT);
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  facade.removeCommand(ApplicationNotificationConstants.FIELD_MOUSE_MOVE);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     facade.sendNotification(ApplicationNotificationConstants.MENU_SELECTED_DEFAULT_SUB_NAVIGATION_POINT);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        addr102:
                        facade.sendNotification(VirtualTaskNotificationInterest.APPLICATIONMODES_DESTROY_DEINIT);
                        if(_loc7_)
                        {
                        }
                     }
                     §§goto(addr126);
                  }
               }
               §§goto(addr120);
            }
            if(facade.hasMediator(DemolitionQueryMiniLayerMediator.NAME))
            {
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  addr120:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,DemolitionQueryMiniLayerMediator.NAME);
                  §§goto(addr126);
               }
            }
            addr126:
            var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            for each(_loc3_ in _loc2_.playfieldSwitchObjects)
            {
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  _loc3_.iconVisibility = true;
               }
            }
            return;
         }
         §§goto(addr102);
      }
   }
}

