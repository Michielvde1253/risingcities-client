package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementExpiredMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ImprovementExpiredMiniLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenExpiredImprovementMiniLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenExpiredImprovementMiniLayerCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc6_:ImprovementMiniLayerVo = null;
         var _loc7_:PopupSettingsVo = null;
         var _loc2_:ImprovementLayerProxy = facade.retrieveProxy(ImprovementLayerProxy.NAME) as ImprovementLayerProxy;
         var _loc3_:Number = Number(param1.getBody().slotId);
         var _loc4_:Number = Number(param1.getBody().buildingId);
         var _loc5_:ImprovementVo = param1.getBody().impro;
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(_loc3_);
            if(!_loc8_)
            {
               §§push(§§pop());
               if(!(_loc8_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        addr105:
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           §§pop();
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              §§push(_loc4_);
                           }
                        }
                        §§pop();
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§goto(addr115);
                        }
                     }
                  }
                  §§goto(addr97);
               }
               addr96:
               addr97:
               if(§§pop())
               {
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     §§goto(addr105);
                  }
               }
               addr115:
               if(Boolean(_loc5_))
               {
               }
               return;
               §§push(§§pop());
            }
            §§push(§§pop());
            if(_loc9_)
            {
               §§goto(addr96);
            }
            §§goto(addr115);
         }
         _loc6_ = _loc2_.getImprovementMiniLayerVo(_loc5_,_loc3_,_loc4_);
         if(_loc6_)
         {
            _loc7_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
            _loc7_.modal = true;
            if(_loc9_ || Boolean(_loc3_))
            {
               _loc7_.viewClass = ImprovementExpiredMiniLayer;
               if(_loc9_ || Boolean(param1))
               {
                  _loc7_.mediatorClass = ImprovementExpiredMiniLayerMediator;
                  if(_loc9_ || Boolean(param1))
                  {
                  }
               }
               addr184:
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc7_);
            }
            _loc7_.mediatorName = ImprovementExpiredMiniLayerMediator.NAME;
            if(!(_loc8_ && Boolean(this)))
            {
               _loc7_.data = _loc6_;
               if(_loc9_)
               {
                  §§goto(addr184);
               }
            }
         }
         §§goto(addr115);
      }
   }
}

