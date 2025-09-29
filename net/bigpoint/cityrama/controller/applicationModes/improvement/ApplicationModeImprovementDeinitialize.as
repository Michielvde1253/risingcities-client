package net.bigpoint.cityrama.controller.applicationModes.improvement
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ImprovementInventoryMediator;
   import net.bigpoint.cityrama.view.hud.HUDMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ApplicationModeImprovementDeinitialize extends SimpleCommand
   {
      public function ApplicationModeImprovementDeinitialize()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK);
            if(_loc3_)
            {
               facade.removeCommand(ApplicationNotificationConstants.FIELD_MOUSE_MOVE);
               if(!_loc2_)
               {
                  facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER);
                  if(_loc2_)
                  {
                  }
                  facade.sendNotification(ApplicationNotificationConstants.SHOW_ALL_ICONS);
                  addr79:
                  if(_loc3_ || _loc2_)
                  {
                     addr97:
                     facade.sendNotification(ApplicationNotificationConstants.DETACH_IMPROVEMENT_FROM_CURSOR);
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  facade.sendNotification(VirtualTaskNotificationInterest.APPLICATIONMODES_IMROVEMENT_DEINIT);
               }
               addr68:
               facade.sendNotification(ApplicationNotificationConstants.HIDE_IMPROVEMENT_ICONS);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr79);
               }
               §§goto(addr97);
            }
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT);
            if(_loc3_)
            {
               facade.removeMediator(ImprovementInventoryMediator.NAME);
               if(_loc2_)
               {
               }
               §§goto(addr97);
            }
            (facade.retrieveMediator(HUDMediator.NAME) as HUDMediator).visible(true);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr68);
            }
            §§goto(addr79);
         }
      }
   }
}

