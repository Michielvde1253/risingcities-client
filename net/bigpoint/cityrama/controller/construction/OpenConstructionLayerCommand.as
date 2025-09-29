package net.bigpoint.cityrama.controller.construction
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerDataProxy;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerMediator;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.constructionLayer.ConstructionLayer;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenConstructionLayerCommand extends SimpleCommand
   {
      public function OpenConstructionLayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:BillboardObject = param1.getBody() as BillboardObject;
         if(!_loc8_)
         {
            §§push(_loc2_ == null);
            if(!_loc8_)
            {
               §§push(§§pop());
               if(!_loc8_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc8_ && Boolean(_loc2_)))
                     {
                        §§pop();
                        if(_loc7_)
                        {
                           §§push(_loc2_.billboardObjectVo);
                           if(!_loc8_)
                           {
                              §§push(§§pop() == null);
                              if(_loc8_ && _loc3_)
                              {
                              }
                              §§goto(addr137);
                           }
                           addr76:
                           §§push(§§pop().configPlayfieldItemVo == null);
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              addr86:
                              if(§§pop())
                              {
                                 if(_loc8_)
                                 {
                                 }
                              }
                              §§push(_loc2_.billboardObjectVo);
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 §§push(Boolean(§§pop().configPlayfieldItemVo.isUpgrade));
                                 if(!_loc8_)
                                 {
                                    addr119:
                                    if(!§§pop())
                                    {
                                       if(!_loc8_)
                                       {
                                          §§pop();
                                          addr123:
                                          §§push(_loc2_.billboardObjectVo);
                                       }
                                    }
                                 }
                              }
                              §§push(§§pop().isUnderConstruction());
                              if(_loc8_)
                              {
                              }
                           }
                           addr136:
                           addr137:
                           var _loc3_:* = §§pop();
                           var _loc4_:ConstructionLayerDataProxy = facade.retrieveProxy(ConstructionLayerDataProxy.NAME) as ConstructionLayerDataProxy;
                           if(_loc4_ == null)
                           {
                              if(!_loc8_)
                              {
                                 return;
                              }
                           }
                           var _loc5_:ConstructionLayerVo = _loc4_.CreateConstructionLayerVo(_loc2_,_loc3_);
                           var _loc6_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
                           _loc6_.modal = true;
                           if(!_loc8_)
                           {
                              _loc6_.mediatorName = ConstructionLayerMediator.NAME;
                              if(_loc7_ || _loc3_)
                              {
                                 _loc6_.mediatorClass = ConstructionLayerMediator;
                                 if(_loc7_)
                                 {
                                    _loc6_.viewClass = ConstructionLayer;
                                    if(_loc7_ || Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr212);
                              }
                              §§goto(addr207);
                           }
                           _loc6_.data = _loc5_;
                           if(!_loc8_)
                           {
                              addr207:
                              facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc6_);
                              §§goto(addr212);
                           }
                           addr212:
                           return;
                           §§push(§§pop());
                        }
                     }
                     §§push(!§§pop());
                     if(_loc7_ || _loc3_)
                     {
                        §§goto(addr136);
                     }
                     §§goto(addr137);
                  }
                  §§push(§§pop());
                  if(_loc7_)
                  {
                  }
                  §§goto(addr119);
               }
               if(!§§pop())
               {
                  if(_loc8_)
                  {
                  }
                  §§goto(addr119);
               }
               §§goto(addr86);
            }
            §§pop();
            if(_loc7_ || _loc3_)
            {
               §§push(_loc2_.billboardObjectVo);
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  §§goto(addr76);
               }
               §§goto(addr86);
            }
            §§goto(addr123);
         }
      }
   }
}

