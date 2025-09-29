package net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.controller.field.BluePrintSelectedCommand;
   import net.bigpoint.cityrama.controller.options.OptionsLayerChangeUserDataCommand;
   import net.bigpoint.cityrama.controller.options.OptionsMusicButtonChangedStateCommand;
   import net.bigpoint.cityrama.controller.options.OptionsSoundsButtonChangedStateCommand;
   import net.bigpoint.cityrama.controller.options.OptionsZoomButtonChangedStateCommand;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ControllerPrepCommandMenu extends SimpleCommand
   {
      public function ControllerPrepCommandMenu()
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            facade.registerCommand(ApplicationNotificationConstants.BLUEPRINT_SELECTED,BluePrintSelectedCommand);
            if(!(_loc3_ && Boolean(this)))
            {
               facade.registerCommand(ApplicationNotificationConstants.OPTIONS_LAYER_OPEN_USER_DATA,OptionsLayerChangeUserDataCommand);
               if(!_loc3_)
               {
                  facade.registerCommand(OptionsMenuNavigationConstants.TOGGLE_MUSIC,OptionsMusicButtonChangedStateCommand);
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr77);
            }
            §§goto(addr72);
         }
         facade.registerCommand(OptionsMenuNavigationConstants.TOGGLE_SOUND,OptionsSoundsButtonChangedStateCommand);
         if(!(_loc3_ && Boolean(param1)))
         {
            addr72:
            facade.registerCommand(OptionsMenuNavigationConstants.TOGGLE_ZOOM,OptionsZoomButtonChangedStateCommand);
            §§goto(addr77);
         }
         addr77:
      }
   }
}

