package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.ImprovementInfoMiniLayerComponent;
   import net.bigpoint.cityrama.view.miniLayer.ui.ImprovementClickInfoMiniLayer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ImprovementClickInfoMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ImprovementClickInfoMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "ImprovementClickInfoMiniLayerMediator";
         if(_loc2_)
         {
         }
         §§goto(addr29);
      }
      
      public static const LINE_ID_0:uint = 0;
      
      addr29:
      
      private var _data:ImprovementMiniLayerVo;
      
      public function ImprovementClickInfoMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.onRegister();
            if(!_loc1_)
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this,UserInterfaceInfoLayerMediator.DELAY_SMOOTH));
               if(_loc1_)
               {
               }
               §§goto(addr62);
            }
         }
         this.addListener();
         addr62:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            §§push(ImprovementClickInfoMiniLayer.FEATURE_IMPROVEMENT);
            if(_loc1_ || _loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleFeatureScreen);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§goto(addr77);
                  }
                  addr93:
                  addr77:
                  §§push(ImprovementInfoMiniLayerComponent.IMPROVEMENT_OVER);
                  if(_loc1_ || _loc1_)
                  {
                     addr86:
                     §§pop().addEventListener(§§pop(),this.handleImprovementOver);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr98);
                  }
                  §§pop().addEventListener(§§pop(),this.handleImprovementOut);
                  addr98:
                  return;
                  §§push(ImprovementInfoMiniLayerComponent.IMPROVEMENT_OUT);
               }
            }
            §§goto(addr86);
         }
         §§goto(addr93);
         §§push(this.component);
      }
      
      private function handleImprovementOut(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function handleImprovementOver(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || _loc2_)
         {
            param1.stopPropagation();
         }
         §§push(this._data.improvementVo.config.id);
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:ImprovementInfoMiniLayerComponent = param1.target as ImprovementInfoMiniLayerComponent;
         var _loc4_:Point = _loc3_.improvementGroup.localToGlobal(new Point());
         _loc4_.x += _loc3_.improvementGroup.width / 2;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
               "cid":_loc2_,
               "lineId":LINE_ID_0,
               "pt":_loc4_,
               "impro":this._data.improvementVo
            },this.getMediatorName());
         }
      }
      
      private function handleFeatureScreen(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = new Object();
         if(_loc3_ || Boolean(this))
         {
            _loc2_.quest = false;
            if(!_loc4_)
            {
               _loc2_.feature = QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_EFFECTS;
               if(_loc3_)
               {
               }
               §§goto(addr51);
            }
         }
         sendNotification(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN,_loc2_);
         addr51:
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.onRemove();
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         this.removeListener();
         addr26:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(ImprovementClickInfoMiniLayer.FEATURE_IMPROVEMENT);
                     if(_loc1_ || _loc2_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleFeatureScreen);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr88);
                     }
                     §§goto(addr71);
                  }
                  addr67:
                  §§push(ImprovementInfoMiniLayerComponent.IMPROVEMENT_OVER);
                  if(_loc1_)
                  {
                     addr71:
                     §§pop().removeEventListener(§§pop(),this.handleImprovementOver);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(this.component);
                     }
                     §§goto(addr88);
                  }
                  §§goto(addr85);
               }
            }
            addr83:
            addr85:
            §§pop().removeEventListener(§§pop(),this.handleImprovementOut);
            addr88:
            return;
            §§push(ImprovementInfoMiniLayerComponent.IMPROVEMENT_OUT);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§goto(addr67);
         }
         §§goto(addr83);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.IMPROVEMENT_UPDATED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ImprovementVo = null;
         var _loc3_:* = param1.getName();
         if(_loc5_)
         {
            §§goto(addr133);
         }
         §§push(0);
         if(_loc5_ || Boolean(_loc2_))
         {
         }
         addr133:
         if(ApplicationNotificationConstants.IMPROVEMENT_UPDATED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = param1.getBody() as ImprovementVo;
               if(_loc5_ || Boolean(param1))
               {
                  addr100:
                  if(_loc2_)
                  {
                     if(_loc5_)
                     {
                        §§push(_loc2_.equippedBuildingId);
                        if(_loc5_ || Boolean(param1))
                        {
                           addr91:
                           §§push(this._data);
                           if(_loc5_)
                           {
                              addr92:
                              §§push(§§pop().improvementVo);
                              if(_loc5_ || Boolean(this))
                              {
                                 addr93:
                                 §§push(§§pop().equippedBuildingId);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr94:
                                       if(§§pop())
                                       {
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                    }
                                    §§pop();
                                    if(_loc5_)
                                    {
                                       §§push(_loc2_.currentSlotId);
                                    }
                                 }
                                 §§goto(addr94);
                                 §§push(§§pop() == §§pop());
                              }
                              §§goto(addr93);
                              §§push(§§pop().currentSlotId);
                           }
                           §§goto(addr92);
                           §§push(§§pop().improvementVo);
                        }
                        §§goto(addr91);
                        §§push(this._data);
                     }
                  }
                  break;
               }
               this.handleClose(null);
               §§goto(addr100);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(param1 is ImprovementMiniLayerVo)
            {
               if(_loc3_)
               {
                  this._data = param1 as ImprovementMiniLayerVo;
                  if(_loc3_)
                  {
                     this.component.data = this._data;
                  }
               }
            }
         }
      }
      
      public function get component() : ImprovementClickInfoMiniLayer
      {
         return super.viewComponent as ImprovementClickInfoMiniLayer;
      }
   }
}

