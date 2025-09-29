package net.bigpoint.cityrama.controller.applicationStartup
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.server.ServerConfigProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LanguageFilesLoadedCommand extends SimpleCommand implements ICommand
   {
      public function LanguageFilesLoadedCommand()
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ServerConfigProxy = ServerConfigProxy(facade.retrieveProxy(ServerConfigProxy.NAME));
         if(_loc4_)
         {
            _loc2_.loadServer(0);
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         facade.removeCommand(ApplicationNotificationConstants.LOCALE_LOADED);
         addr40:
      }
   }
}

