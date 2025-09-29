package net.bigpoint.cityrama.controller.departmentBook
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.schoolBook.SchoolBookMediator;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SchoolBook;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DepartmentOpenAcademyPopupCommand extends SimpleCommand
   {
      public function DepartmentOpenAcademyPopupCommand()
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
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(!_loc6_)
         {
            _loc3_.modal = true;
            if(_loc6_ && Boolean(_loc3_))
            {
            }
            §§goto(addr65);
         }
         _loc3_.mediatorName = SchoolBookMediator.NAME;
         if(_loc5_)
         {
            _loc3_.mediatorClass = SchoolBookMediator;
            if(_loc5_ || Boolean(_loc3_))
            {
            }
            §§goto(addr65);
         }
         _loc3_.viewClass = SchoolBook;
         addr65:
         var _loc4_:Vector.<AcademyFieldObject> = _loc2_.getAcademyList();
         §§push(Boolean(_loc4_));
         if(_loc5_ || Boolean(_loc2_))
         {
            if(§§pop())
            {
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§pop();
                  §§goto(addr137);
               }
            }
         }
         if(§§pop())
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               _loc3_.data = _loc4_[0];
               if(_loc6_)
               {
               }
            }
            sendNotification(VirtualTaskNotificationInterest.ACADEMY_LAYER_OPENED);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
            }
         }
         addr137:
         if(_loc5_ || Boolean(param1))
         {
            §§push(_loc4_.length > 0);
         }
      }
   }
}

