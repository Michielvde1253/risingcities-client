package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementClickInfoMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ImprovementClickInfoMiniLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenClickInfoImprovementMiniLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenClickInfoImprovementMiniLayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
         if(_loc9_ || Boolean(param1))
         {
            §§push(_loc3_);
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(_loc9_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§pop();
                           §§goto(addr116);
                        }
                     }
                     addr101:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc9_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc8_)
                        {
                        }
                        §§goto(addr116);
                     }
                  }
               }
               §§goto(addr115);
            }
            §§push(§§pop());
            if(!(_loc8_ && Boolean(this)))
            {
               §§goto(addr101);
            }
            §§goto(addr115);
         }
         addr115:
         if(§§pop())
         {
            §§goto(addr116);
         }
         addr116:
         if(_loc9_ || Boolean(param1))
         {
            §§push(_loc4_);
         }
         if(_loc6_ = _loc2_.getImprovementMiniLayerVo(_loc5_,_loc3_,_loc4_))
         {
            _loc7_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
            _loc7_.modal = true;
            if(!_loc8_)
            {
               _loc7_.viewClass = ImprovementClickInfoMiniLayer;
               if(_loc8_)
               {
               }
               addr164:
               _loc7_.data = _loc6_;
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  addr174:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc7_);
               }
            }
            _loc7_.mediatorClass = ImprovementClickInfoMiniLayerMediator;
            if(_loc9_ || Boolean(param1))
            {
               _loc7_.mediatorName = ImprovementClickInfoMiniLayerMediator.NAME;
               if(_loc9_)
               {
               }
               §§goto(addr174);
            }
            §§goto(addr164);
         }
         Boolean(_loc5_);
      }
   }
}

