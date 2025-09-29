package net.bigpoint.cityrama.controller.cinema
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cinema.CinemaProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.cinema.CinemaLayerMediator;
   import net.bigpoint.cityrama.view.cinema.ui.CinemaLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenCinemaLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenCinemaLayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:PopupSettingsVo = null;
         var _loc2_:CinemaProxy = facade.retrieveProxy(CinemaProxy.NAME) as CinemaProxy;
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(_loc2_.disabledByAID);
            if(!_loc4_)
            {
               §§push(!§§pop());
               if(_loc5_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§push(_loc2_.inMaintenance);
                           if(!_loc4_)
                           {
                              §§push(!§§pop());
                           }
                        }
                     }
                  }
               }
            }
            if(!§§pop())
            {
            }
            §§goto(addr146);
         }
         _loc3_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(!(_loc4_ && Boolean(this)))
         {
            _loc3_.modal = true;
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               _loc3_.mediatorName = CinemaLayerMediator.NAME;
               if(!(_loc4_ && Boolean(param1)))
               {
                  _loc3_.mediatorClass = CinemaLayerMediator;
                  if(_loc5_)
                  {
                  }
                  addr141:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
               }
               addr130:
               _loc3_.data = _loc2_.cinemaLayerVo;
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr141);
               }
            }
            §§goto(addr146);
         }
         _loc3_.viewClass = CinemaLayer;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr130);
         }
         addr146:
      }
   }
}

