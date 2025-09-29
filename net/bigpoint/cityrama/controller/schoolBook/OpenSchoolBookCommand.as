package net.bigpoint.cityrama.controller.schoolBook
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.schoolBook.SchoolBookMediator;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SchoolBook;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenSchoolBookCommand extends SimpleCommand
   {
      public function OpenSchoolBookCommand()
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
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:BillboardObjectVo = param1.getBody() as BillboardObjectVo;
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(_loc5_ || Boolean(this))
         {
            _loc3_.modal = true;
            if(!_loc4_)
            {
               _loc3_.mediatorName = SchoolBookMediator.NAME;
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  _loc3_.mediatorClass = SchoolBookMediator;
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     _loc3_.viewClass = SchoolBook;
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr88:
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
                  }
               }
            }
            §§goto(addr93);
         }
         _loc3_.data = _loc2_;
         if(!_loc4_)
         {
            §§goto(addr88);
         }
         addr93:
      }
   }
}

