package net.bigpoint.cityrama.view.quest.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColorStroke;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestTaskVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LinkedText;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.filters.GlowFilter;
   import spark.primitives.Rect;
   
   public class QuestDetailTaskComponent extends Group implements IStateClient2
   {
      public static const EVENT_SKIP_TASK:String = "EVENT_SKIP_CLICKED";
      
      public static const EVENT_DEPOSIT:String = "EVENT_DEPOSIT";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         EVENT_SKIP_TASK = "EVENT_SKIP_CLICKED";
         if(_loc2_)
         {
         }
         §§goto(addr28);
      }
      
      public static const EVENT_GET_RC:String = "EVENT_GET_RC";
      
      if(_loc1_)
      {
         EVENT_DEPOSIT = "EVENT_DEPOSIT";
      }
      addr28:
      
      private var _1381421030_QuestDetailTaskComponent_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _1381374734_QuestDetailTaskComponent_GlowFilter2:GlowFilter;
      
      private var _976409514_QuestDetailTaskComponent_GradientEntry1:GradientEntry;
      
      private var _976409515_QuestDetailTaskComponent_GradientEntry2:GradientEntry;
      
      private var _1920013862_QuestDetailTaskComponent_SolidColorStroke1:SolidColorStroke;
      
      private var _371311760depositButton:MultistateButton;
      
      private var _1347528408depositProgressBar:SlimProgressBarComponent;
      
      private var _2110448212depositProgressGroup:HGroup;
      
      private var _2114546377depositProgressLabel:LocaLabel;
      
      private var _538174524rcPriceLabel:LocaLabel;
      
      private var _319513199skipButton:DynamicPlusButton;
      
      private var _410477666taskIcon:BriskImageDynaLib;
      
      private var _162792559taskLabel:LinkedText;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dirty:Boolean;
      
      private var _data:QuestTaskVo;
      
      private var _currentState:String;
      
      public function QuestDetailTaskComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.percentHeight = 100;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr563);
               }
               §§goto(addr58);
            }
            this.minHeight = 1;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         this.mxmlContent = [this._QuestDetailTaskComponent_HGroup1_c(),this._QuestDetailTaskComponent_HGroup2_c()];
         if(!_loc1_)
         {
            addr58:
            this.currentState = "normal";
            if(_loc2_ || _loc1_)
            {
               states = [new State({
                  "name":"normal",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry1",
                     "name":"color",
                     "value":8639213
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry2",
                     "name":"color",
                     "value":5747938
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GlowFilter2",
                     "name":"color",
                     "value":8648959
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_SolidColorStroke1",
                     "name":"color",
                     "value":1813193
                  }),new SetProperty().initializeFromObject({
                     "target":"taskLabel",
                     "name":"styleName",
                     "value":"taskActive"
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"styleName",
                     "value":"taskLabelActiveNew"
                  })]
               }),new State({
                  "name":"locked",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry1",
                     "name":"color",
                     "value":15527148
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry2",
                     "name":"color",
                     "value":14013905
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GlowFilter2",
                     "name":"color",
                     "value":15790319
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_SolidColorStroke1",
                     "name":"color",
                     "value":13750737
                  }),new SetProperty().initializeFromObject({
                     "target":"taskIcon",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_BriskImageDynaLib2",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"taskLabel",
                     "name":"styleName",
                     "value":"taskLocked"
                  }),new SetProperty().initializeFromObject({
                     "target":"taskLabel",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressBar",
                     "name":"progress",
                     "value":0
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressBar",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressBar",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"styleName",
                     "value":"taskLabelActiveNew"
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"depositButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"depositButton",
                     "name":"alpha",
                     "value":0.3
                  }),new SetProperty().initializeFromObject({
                     "target":"skipButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"skipButton",
                     "name":"alpha",
                     "value":0.3
                  })]
               }),new State({
                  "name":"done",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry1",
                     "name":"color",
                     "value":11197005
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry2",
                     "name":"color",
                     "value":7520562
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GlowFilter2",
                     "name":"color",
                     "value":14090129
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_SolidColorStroke1",
                     "name":"color",
                     "value":8044035
                  }),new SetProperty().initializeFromObject({
                     "target":"taskLabel",
                     "name":"styleName",
                     "value":"taskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressBar",
                     "name":"progress",
                     "value":1
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"rcPriceLabel",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"depositButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"depositButton",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"skipButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"skipButton",
                     "name":"visible",
                     "value":false
                  })]
               }),new State({
                  "name":"donePreview",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry1",
                     "name":"color",
                     "value":11197005
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GradientEntry2",
                     "name":"color",
                     "value":7520562
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_GlowFilter2",
                     "name":"color",
                     "value":14090129
                  }),new SetProperty().initializeFromObject({
                     "target":"_QuestDetailTaskComponent_SolidColorStroke1",
                     "name":"color",
                     "value":8044035
                  }),new SetProperty().initializeFromObject({
                     "target":"taskIcon",
                     "name":"dynaBmpSourceName",
                     "value":"task_checkmark_grey"
                  }),new SetProperty().initializeFromObject({
                     "target":"taskIcon",
                     "name":"dynaLibName",
                     "value":"gui_popups_questPopup"
                  }),new SetProperty().initializeFromObject({
                     "target":"taskLabel",
                     "name":"styleName",
                     "value":"taskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressBar",
                     "name":"progress",
                     "value":1
                  }),new SetProperty().initializeFromObject({
                     "target":"depositProgressLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  })]
               })];
               addr68:
            }
            addr563:
            return;
         }
         §§goto(addr68);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc3_ && _loc3_))
            {
               §§push(this._data);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc3_ && _loc3_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_)
                           {
                              §§push(this._dirty);
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              §§goto(addr519);
                           }
                           addr68:
                           §§push(this.taskIcon);
                           if(!_loc3_)
                           {
                              §§pop().briskDynaVo = this._data.getTaskIconVo();
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(this.taskLabel);
                                 if(_loc2_)
                                 {
                                    §§push(true);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§pop().linksEnabled = §§pop();
                                       if(_loc2_ || _loc3_)
                                       {
                                          §§push(this.taskLabel);
                                          if(!_loc3_)
                                          {
                                             §§push(this._data);
                                             if(!_loc3_)
                                             {
                                                §§pop().text = §§pop().taskText;
                                                if(_loc2_)
                                                {
                                                   §§push(this.taskLabel);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   §§goto(addr600);
                                                }
                                                addr405:
                                                §§push(this._data);
                                                if(!_loc3_)
                                                {
                                                   addr409:
                                                   §§push(§§pop().isSkippable);
                                                   if(_loc3_ && _loc3_)
                                                   {
                                                   }
                                                   §§goto(addr519);
                                                }
                                             }
                                             §§goto(addr121);
                                          }
                                       }
                                       addr339:
                                       §§push(this.depositButton);
                                       if(!_loc3_)
                                       {
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                             §§push(§§pop().currentDepositStock > 0);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc2_)
                                                   {
                                                      §§pop();
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§push(this._data);
                                                         if(_loc3_ && _loc2_)
                                                         {
                                                         }
                                                         §§goto(addr396);
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr382);
                                       }
                                       §§goto(addr396);
                                    }
                                    §§goto(addr601);
                                 }
                                 addr121:
                                 §§pop().linkParameter = §§pop().linkParameter;
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§push(this.skipButton);
                                    if(!_loc3_)
                                    {
                                       §§push(this._data);
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§push(§§pop().isSkippable);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§goto(addr186);
                                          }
                                          addr440:
                                          §§pop().showPlus = §§pop();
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             addr448:
                                             §§push(this.skipButton);
                                             if(_loc2_)
                                             {
                                                addr452:
                                                §§goto(addr454);
                                                §§push(this._data);
                                             }
                                             §§goto(addr616);
                                          }
                                          §§goto(addr546);
                                       }
                                       §§goto(addr175);
                                    }
                                    §§push(this._data);
                                    if(_loc2_ || _loc2_)
                                    {
                                       addr175:
                                       §§push(§§pop().isCompleted);
                                       if(_loc2_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc2_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr440);
                                       }
                                       addr186:
                                       §§push(§§pop());
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                §§pop();
                                                if(_loc2_)
                                                {
                                                }
                                                addr424:
                                                §§push(this._data);
                                                if(_loc2_ || _loc3_)
                                                {
                                                   addr455:
                                                   §§push(§§pop().currentRealCurrency);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(§§pop() < this._data.instantFinishCosts);
                                                   }
                                                   §§pop().priceToConfirm = §§pop();
                                                   if(_loc3_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr527);
                                                }
                                                addr454:
                                                §§goto(addr455);
                                                §§push(§§pop().instantFinishCosts);
                                             }
                                          }
                                       }
                                       §§pop().visible = §§pop();
                                       if(_loc2_ || _loc3_)
                                       {
                                          var _loc1_:*;
                                          this.depositProgressGroup.includeInLayout = _loc1_ = this.depositButton.visible = this._data.isDepositTask && !this._data.isCompleted;
                                          this.depositProgressGroup.visible = _loc1_;
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr616);
                                       }
                                       §§goto(addr519);
                                    }
                                    §§goto(addr455);
                                 }
                                 §§push(this.depositProgressBar);
                                 if(_loc2_ || _loc2_)
                                 {
                                    addr283:
                                    §§pop().toolTip = this._data.depositBarTooltip;
                                    if(!_loc3_)
                                    {
                                       §§push(this.depositButton);
                                       if(_loc2_ || _loc1_)
                                       {
                                          addr382:
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                             §§push(§§pop().depositButtonLabel);
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§pop().label = §§pop();
                                                if(_loc3_)
                                                {
                                                }
                                                §§goto(addr546);
                                             }
                                             addr397:
                                             §§pop().toolTip = §§pop();
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                §§goto(addr405);
                                             }
                                             §§push(this._data);
                                          }
                                          §§push(§§pop().isCompleted);
                                          if(_loc2_)
                                          {
                                             §§push(!§§pop());
                                          }
                                          §§pop().enabled = §§pop();
                                          if(!_loc3_)
                                          {
                                             addr385:
                                             §§push(this.depositButton);
                                             if(!(_loc3_ && _loc1_))
                                             {
                                                addr396:
                                                §§goto(addr397);
                                                §§push(this._data.depositButtonTooltip);
                                             }
                                          }
                                          §§push(this.skipButton);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr424);
                                          }
                                          §§goto(addr452);
                                       }
                                       §§goto(addr636);
                                    }
                                    §§goto(addr609);
                                 }
                                 addr519:
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       addr527:
                                       TweenMax.to(this.taskIcon,0,{"colorMatrixFilter":{
                                          "amount":1,
                                          "saturation":0
                                       }});
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          addr546:
                                          TweenMax.to(this.skipButton,0,{"colorMatrixFilter":{
                                             "amount":1,
                                             "saturation":0
                                          }});
                                          if(_loc2_)
                                          {
                                             TweenMax.to(this.depositButton,0,{"colorMatrixFilter":{
                                                "amount":1,
                                                "saturation":0
                                             }});
                                             if(_loc2_ || _loc1_)
                                             {
                                                addr579:
                                                TweenMax.to(this.depositProgressBar,0,{"colorMatrixFilter":{
                                                   "amount":1,
                                                   "saturation":0
                                                }});
                                                if(_loc2_ || _loc2_)
                                                {
                                                   addr601:
                                                   this.taskLabel.linksEnabled = false;
                                                   addr600:
                                                   if(_loc2_ || _loc1_)
                                                   {
                                                   }
                                                }
                                                addr609:
                                             }
                                          }
                                       }
                                       §§goto(addr649);
                                    }
                                    this.skipButton.filters = [];
                                    §§goto(addr616);
                                 }
                                 else
                                 {
                                    addr612:
                                    this.taskIcon.filters = [];
                                    if(_loc2_)
                                    {
                                       addr616:
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr636:
                                          this.depositButton.filters = [];
                                          if(_loc3_ && _loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr649);
                                    }
                                 }
                                 this.depositProgressBar.filters = [];
                                 addr649:
                                 return;
                                 §§push(this._data);
                              }
                              §§push(this.depositProgressLabel);
                              §§push(this._data.depositedItemAmount + " / ");
                              if(_loc2_)
                              {
                                 §§push(§§pop() + this._data.neededItemDepositAmount);
                              }
                              §§pop().text = §§pop();
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§goto(addr339);
                              }
                              §§goto(addr616);
                           }
                           §§goto(addr612);
                        }
                        §§push(§§pop());
                        if(_loc3_)
                        {
                        }
                        addr236:
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(this.depositProgressBar);
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(this._data);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§push(§§pop().depositedItemAmount);
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop() / this._data.neededItemDepositAmount);
                                    }
                                    §§pop().progress = §§pop();
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr121);
                                    }
                                    §§goto(addr527);
                                 }
                                 §§goto(addr283);
                              }
                              §§goto(addr519);
                           }
                           §§goto(addr385);
                        }
                        §§goto(addr405);
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           this._dirty = false;
                           if(_loc2_)
                           {
                              §§goto(addr68);
                           }
                           §§goto(addr121);
                        }
                        §§goto(addr382);
                     }
                     §§goto(addr527);
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr382);
                     }
                     §§goto(addr448);
                  }
                  addr471:
                  §§push(this._data);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(§§pop().isCompleted);
                     if(_loc2_ || _loc1_)
                     {
                        addr488:
                        if(§§pop())
                        {
                           if(_loc2_ || _loc3_)
                           {
                              §§push(this.taskLabel);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(false);
                                 if(!_loc3_)
                                 {
                                    §§pop().linksEnabled = §§pop();
                                    if(_loc3_ && _loc1_)
                                    {
                                    }
                                    §§goto(addr579);
                                 }
                              }
                              §§goto(addr601);
                           }
                        }
                        §§goto(addr397);
                     }
                     §§goto(addr519);
                  }
               }
               §§goto(addr519);
               §§push(§§pop().isLocked);
            }
            this.rcPriceLabel.text = this._data.skipText;
            if(!_loc3_)
            {
               §§goto(addr471);
            }
            §§goto(addr616);
         }
         §§push(this._data);
         if(_loc2_ || Boolean(this))
         {
            §§push(§§pop().isDepositTask);
            if(_loc2_)
            {
               §§goto(addr236);
            }
            §§goto(addr488);
         }
         §§goto(addr409);
      }
      
      private function handleDepositClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.depositButton.enabled = false;
            if(_loc2_)
            {
               dispatchEvent(new Event(EVENT_DEPOSIT,true,true));
            }
         }
      }
      
      private function skipButtonClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.skipButton);
            if(!_loc2_)
            {
               if(§§pop().showPlus)
               {
                  if(!_loc2_)
                  {
                     dispatchEvent(new Event(EVENT_GET_RC,true,true));
                     if(_loc1_)
                     {
                     }
                  }
               }
               else
               {
                  §§push(this.skipButton);
               }
            }
            §§pop().enabled = false;
            if(_loc1_ || _loc1_)
            {
               dispatchEvent(new Event(EVENT_SKIP_TASK,true,true));
            }
         }
      }
      
      private function skipButtonRollOver() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.depositButton.visible = false;
            if(_loc2_)
            {
               this.rcPriceLabel.visible = true;
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr42);
         }
         this.setPreview();
         addr42:
      }
      
      private function setPreview() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.currentState = "donePreview";
            if(_loc2_ || _loc2_)
            {
               this.taskLabel.text = this._data.finishedTaskText;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr78);
            }
            §§goto(addr64);
         }
         if(this._data.isDepositTask)
         {
            if(!_loc1_)
            {
               addr64:
               §§push(this.depositProgressLabel);
               §§push(this._data.neededItemDepositAmount + " / ");
               if(_loc2_)
               {
                  §§push(§§pop() + this._data.neededItemDepositAmount);
               }
               §§pop().text = §§pop();
               §§goto(addr78);
            }
         }
         addr78:
      }
      
      private function skipButtonRollOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.depositButton.visible = true;
            if(!(_loc2_ && _loc1_))
            {
               this.rcPriceLabel.visible = false;
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         this.setToPreviousState();
         addr46:
      }
      
      private function setToPreviousState() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.setState();
            if(!(_loc1_ && _loc2_))
            {
               this._dirty = true;
               if(_loc1_ && _loc1_)
               {
               }
            }
            invalidateProperties();
         }
      }
      
      public function set data(param1:QuestTaskVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != null)
            {
               if(_loc3_ || _loc3_)
               {
                  this._data = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     this._dirty = true;
                     if(!_loc2_)
                     {
                        this.setState();
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      public function get data() : QuestTaskVo
      {
         return this._data;
      }
      
      private function setState() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._data);
            if(_loc2_)
            {
               §§push(§§pop().isCompleted);
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        this.currentState = "done";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr77:
                  }
                  else
                  {
                     §§push(this._data);
                  }
               }
               addr64:
               if(§§pop())
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this.currentState = "locked";
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
               else
               {
                  this.currentState = "normal";
               }
            }
            §§goto(addr64);
            §§push(§§pop().isLocked);
         }
      }
      
      private function _QuestDetailTaskComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.minHeight = 1;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr122:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr127:
                        _loc1_.document = this;
                     }
                  }
                  §§goto(addr130);
               }
               _loc1_.maxHeight = 268;
               if(_loc2_ && Boolean(this))
               {
               }
               addr130:
               return _loc1_;
            }
            _loc1_.minWidth = 1;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.filters = [this._QuestDetailTaskComponent_GlowFilter1_c(),this._QuestDetailTaskComponent_DropShadowFilter1_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr122);
               }
            }
            §§goto(addr127);
         }
         _loc1_.mxmlContent = [this._QuestDetailTaskComponent_Group2_c(),this._QuestDetailTaskComponent_Rect3_c()];
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         §§goto(addr122);
      }
      
      private function _QuestDetailTaskComponent_GlowFilter1_c() : GlowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GlowFilter = new GlowFilter();
         if(_loc3_)
         {
            _loc1_.inner = false;
            if(!_loc2_)
            {
               _loc1_.strength = 1;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.blurX = 1;
         if(!_loc2_)
         {
            _loc1_.blurY = 1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.color = 16777215;
         addr67:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!_loc2_)
         {
            _loc1_.angle = 90;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.distance = 1;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr72);
            }
         }
         _loc1_.strength = 4;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.alpha = 0.4;
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.color = 0;
         addr72:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 60;
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QuestDetailTaskComponent_Rect1_c(),this._QuestDetailTaskComponent_Rect2_c()];
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr66:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = 3;
            if(_loc2_ && _loc3_)
            {
            }
            addr87:
            _loc1_.topLeftRadiusY = 10;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr97:
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.width = 60;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.minHeight = 1;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr139);
                  }
               }
            }
            _loc1_.maxHeight = 268;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr139);
            }
            §§goto(addr145);
         }
         _loc1_.right = 1;
         if(!_loc2_)
         {
            _loc1_.top = 1;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.bottom = 1;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.bottomLeftRadiusX = 10;
                  if(_loc3_)
                  {
                     _loc1_.bottomLeftRadiusY = 10;
                     if(_loc3_)
                     {
                        _loc1_.topLeftRadiusX = 10;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr139:
                     _loc1_.fill = this._QuestDetailTaskComponent_LinearGradient1_c();
                     if(_loc3_)
                     {
                        addr145:
                        _loc1_.filters = [this._QuestDetailTaskComponent_GlowFilter2_i()];
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_.initialized(this,null);
                        }
                     }
                     return _loc1_;
                  }
               }
               §§goto(addr87);
            }
         }
         §§goto(addr97);
      }
      
      private function _QuestDetailTaskComponent_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!_loc2_)
         {
            _loc1_.rotation = 90;
            if(_loc3_)
            {
               _loc1_.entries = [this._QuestDetailTaskComponent_GradientEntry1_i(),this._QuestDetailTaskComponent_GradientEntry2_i()];
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_GradientEntry1_i() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_ || _loc3_)
         {
            this._QuestDetailTaskComponent_GradientEntry1 = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr47);
         }
         BindingManager.executeBindings(this,"_QuestDetailTaskComponent_GradientEntry1",this._QuestDetailTaskComponent_GradientEntry1);
         addr47:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_GradientEntry2_i() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_)
         {
            this._QuestDetailTaskComponent_GradientEntry2 = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         BindingManager.executeBindings(this,"_QuestDetailTaskComponent_GradientEntry2",this._QuestDetailTaskComponent_GradientEntry2);
         addr38:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_GlowFilter2_i() : GlowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GlowFilter = new GlowFilter();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.inner = true;
            if(!_loc3_)
            {
               _loc1_.strength = 1;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.quality = 3;
                  if(!_loc3_)
                  {
                     _loc1_.blurX = 6;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr83:
                  BindingManager.executeBindings(this,"_QuestDetailTaskComponent_GlowFilter2",this._QuestDetailTaskComponent_GlowFilter2);
               }
            }
            §§goto(addr89);
         }
         _loc1_.blurY = 6;
         if(_loc2_ || Boolean(this))
         {
            this._QuestDetailTaskComponent_GlowFilter2 = _loc1_;
            if(_loc3_)
            {
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _QuestDetailTaskComponent_Rect2_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.left = 2;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.right = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 0;
                  if(!_loc3_)
                  {
                     _loc1_.bottom = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr129:
                     _loc1_.initialized(this,null);
                  }
                  _loc1_.bottomLeftRadiusX = 10;
                  if(_loc2_)
                  {
                     _loc1_.bottomLeftRadiusY = 10;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.topLeftRadiusX = 10;
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.topLeftRadiusY = 10;
                           if(_loc2_)
                           {
                           }
                           addr96:
                           _loc1_.width = 60;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                     addr113:
                     _loc1_.minHeight = 1;
                     if(!_loc3_)
                     {
                        _loc1_.maxHeight = 268;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr129);
                  }
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     §§goto(addr96);
                  }
                  §§goto(addr113);
               }
            }
            _loc1_.stroke = this._QuestDetailTaskComponent_SolidColorStroke1_i();
            if(_loc2_)
            {
               §§goto(addr129);
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_SolidColorStroke1_i() : SolidColorStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc3_)
         {
            _loc1_.weight = 1;
            if(_loc3_)
            {
               this._QuestDetailTaskComponent_SolidColorStroke1 = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr43);
            }
         }
         BindingManager.executeBindings(this,"_QuestDetailTaskComponent_SolidColorStroke1",this._QuestDetailTaskComponent_SolidColorStroke1);
         addr43:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Rect3_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 3;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.right = 1;
               if(_loc2_)
               {
                  _loc1_.top = 1;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.bottom = 1;
                     if(_loc3_)
                     {
                     }
                     addr144:
                     _loc1_.initialized(this,null);
                  }
                  _loc1_.bottomRightRadiusX = 10;
                  if(_loc2_)
                  {
                     _loc1_.bottomRightRadiusY = 10;
                     if(!_loc3_)
                     {
                        _loc1_.topRightRadiusX = 10;
                        if(_loc2_)
                        {
                           _loc1_.topRightRadiusY = 10;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr133:
                  _loc1_.fill = this._QuestDetailTaskComponent_LinearGradient2_c();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr144);
                  }
               }
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.minHeight = 1;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr144);
               }
            }
            _loc1_.maxHeight = 268;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr133);
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_LinearGradient2_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.rotation = 90;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.entries = [this._QuestDetailTaskComponent_GradientEntry3_c(),this._QuestDetailTaskComponent_GradientEntry4_c()];
         addr49:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_GradientEntry3_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc2_)
         {
            _loc1_.color = 16777215;
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_GradientEntry4_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc3_)
         {
            _loc1_.color = 15855852;
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._QuestDetailTaskComponent_Group3_c(),this._QuestDetailTaskComponent_VGroup1_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.width = 60;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               addr72:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._QuestDetailTaskComponent_BriskImageDynaLib1_i(),this._QuestDetailTaskComponent_BriskImageDynaLib2_i()];
            if(_loc2_ || _loc2_)
            {
               §§goto(addr72);
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "taskIcon";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            addr89:
            BindingManager.executeBindings(this,"taskIcon",this.taskIcon);
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr89);
         }
         this.taskIcon = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr89);
      }
      
      private function _QuestDetailTaskComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalCenter = -10;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.visible = false;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr103);
               }
               addr93:
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr103);
               }
               §§goto(addr108);
            }
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.dynaBmpSourceName = "icon_locked";
         if(!_loc3_)
         {
            _loc1_.id = "_QuestDetailTaskComponent_BriskImageDynaLib2";
            if(!_loc3_)
            {
               addr76:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr93);
                  }
                  §§goto(addr108);
               }
               §§goto(addr103);
            }
            §§goto(addr108);
         }
         addr103:
         this._QuestDetailTaskComponent_BriskImageDynaLib2 = _loc1_;
         if(!_loc3_)
         {
            addr108:
            BindingManager.executeBindings(this,"_QuestDetailTaskComponent_BriskImageDynaLib2",this._QuestDetailTaskComponent_BriskImageDynaLib2);
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               addr75:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr80:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._QuestDetailTaskComponent_HGroup3_c()];
            if(_loc2_ || _loc2_)
            {
               §§goto(addr75);
            }
         }
         §§goto(addr80);
      }
      
      private function _QuestDetailTaskComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "bottom";
               if(_loc3_)
               {
               }
            }
            §§goto(addr57);
         }
         _loc1_.mxmlContent = [this._QuestDetailTaskComponent_VGroup2_c(),this._QuestDetailTaskComponent_HGroup5_c()];
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr57);
         }
         addr57:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 280;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr57);
            }
            _loc1_.percentHeight = 100;
            addr40:
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr57);
            }
            §§goto(addr67);
         }
         _loc1_.gap = 0;
         if(!_loc2_)
         {
            §§goto(addr40);
         }
         addr57:
         _loc1_.minHeight = 40;
         if(!(_loc2_ && Boolean(this)))
         {
            addr67:
            _loc1_.maxWidth = 280;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._QuestDetailTaskComponent_LinkedText1_i(),this._QuestDetailTaskComponent_HGroup4_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
            }
         }
         _loc1_.document = this;
         addr101:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_LinkedText1_i() : LinkedText
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinkedText = new LinkedText();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 278;
               if(_loc3_)
               {
               }
               §§goto(addr51);
            }
            _loc1_.maxHeight = 40;
            if(!_loc3_)
            {
               §§goto(addr51);
            }
            addr51:
            _loc1_.setStyle("paddingLeft",2);
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.id = "taskLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr84:
            this.taskLabel = _loc1_;
            if(_loc2_)
            {
               addr89:
               BindingManager.executeBindings(this,"taskLabel",this.taskLabel);
            }
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _QuestDetailTaskComponent_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 2;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            _loc1_.width = 280;
            if(_loc3_)
            {
               _loc1_.maxWidth = 280;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._QuestDetailTaskComponent_Group4_c(),this._QuestDetailTaskComponent_SlimProgressBarComponent1_i(),this._QuestDetailTaskComponent_Group5_c(),this._QuestDetailTaskComponent_LocaLabel1_i()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr92);
            }
         }
         _loc1_.id = "depositProgressGroup";
         if(_loc3_ || _loc3_)
         {
            addr80:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr92:
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr107);
               }
            }
            this.depositProgressGroup = _loc1_;
            if(_loc3_)
            {
               §§goto(addr107);
            }
            addr107:
            BindingManager.executeBindings(this,"depositProgressGroup",this.depositProgressGroup);
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _QuestDetailTaskComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 20;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.tint = 10739019;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 170;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.showTrophy = true;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr100);
               }
            }
            _loc1_.id = "depositProgressBar";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.depositProgressBar = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"depositProgressBar",this.depositProgressBar);
         addr100:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 4;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr45);
            }
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.id = "depositProgressLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            addr73:
            this.depositProgressLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"depositProgressLabel",this.depositProgressLabel);
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
               §§goto(addr80);
            }
            addr41:
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._QuestDetailTaskComponent_Group6_c(),this._QuestDetailTaskComponent_DynamicPlusButton1_i()];
               §§goto(addr46);
            }
            §§goto(addr67);
         }
         _loc1_.gap = 0;
         if(_loc2_)
         {
            §§goto(addr41);
         }
         addr46:
         if(_loc2_ || _loc2_)
         {
         }
         addr80:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 125;
            if(_loc2_)
            {
               _loc1_.height = 40;
               if(_loc2_ || _loc3_)
               {
               }
               addr77:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._QuestDetailTaskComponent_HGroup6_c(),this._QuestDetailTaskComponent_MultistateButton1_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr77);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr74);
               }
               addr54:
               _loc1_.mxmlContent = [this._QuestDetailTaskComponent_LocaLabel2_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               §§goto(addr54);
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _QuestDetailTaskComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.styleName = "rcTextnew";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr120);
               }
               _loc1_.maxWidth = 116;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.maxHeight = 36;
                  if(_loc3_)
                  {
                     _loc1_.minWidth = 1;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr120);
               }
            }
            §§goto(addr99);
         }
         _loc1_.minHeight = 1;
         if(!_loc2_)
         {
            _loc1_.id = "rcPriceLabel";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr99:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr109:
                        this.rcPriceLabel = _loc1_;
                        if(!_loc2_)
                        {
                           BindingManager.executeBindings(this,"rcPriceLabel",this.rcPriceLabel);
                        }
                     }
                     §§goto(addr120);
                  }
               }
            }
            addr120:
            return _loc1_;
         }
         §§goto(addr109);
      }
      
      private function _QuestDetailTaskComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__depositButton_click);
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "depositButton";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr80);
                  }
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr80);
               }
            }
         }
         BindingManager.executeBindings(this,"depositButton",this.depositButton);
         addr80:
         this.depositButton = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function __depositButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleDepositClick();
         }
      }
      
      private function _QuestDetailTaskComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 40;
               if(!_loc3_)
               {
                  _loc1_.useConfirmation = true;
                  if(!_loc3_)
                  {
                     _loc1_.iconImageName = "dd_button_icon";
                     if(_loc2_)
                     {
                        _loc1_.iconLibName = "gui_resources_icons";
                        if(!(_loc3_ && _loc2_))
                        {
                           _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                           if(_loc2_)
                           {
                              _loc1_.addEventListener("rollOver",this.__skipButton_rollOver);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr115);
                           }
                           addr98:
                           _loc1_.id = "skipButton";
                           if(!_loc3_)
                           {
                              addr103:
                              if(!_loc1_.document)
                              {
                                 if(_loc2_)
                                 {
                                    §§goto(addr115);
                                 }
                              }
                           }
                        }
                     }
                     addr91:
                     _loc1_.addEventListener("click",this.__skipButton_click);
                     if(!_loc3_)
                     {
                        §§goto(addr98);
                     }
                     §§goto(addr103);
                  }
                  this.skipButton = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr115);
               }
            }
            BindingManager.executeBindings(this,"skipButton",this.skipButton);
            addr115:
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            return _loc1_;
         }
         _loc1_.addEventListener("rollOut",this.__skipButton_rollOut);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr91);
         }
         §§goto(addr98);
      }
      
      public function __skipButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.skipButtonRollOver();
         }
      }
      
      public function __skipButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.skipButtonRollOut();
         }
      }
      
      public function __skipButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.skipButtonClick();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuestDetailTaskComponent_BriskImageDynaLib2() : BriskImageDynaLib
      {
         return this._1381421030_QuestDetailTaskComponent_BriskImageDynaLib2;
      }
      
      public function set _QuestDetailTaskComponent_BriskImageDynaLib2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1381421030_QuestDetailTaskComponent_BriskImageDynaLib2;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     addr70:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuestDetailTaskComponent_BriskImageDynaLib2",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1381421030_QuestDetailTaskComponent_BriskImageDynaLib2 = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr59);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuestDetailTaskComponent_GlowFilter2() : GlowFilter
      {
         return this._1381374734_QuestDetailTaskComponent_GlowFilter2;
      }
      
      public function set _QuestDetailTaskComponent_GlowFilter2(param1:GlowFilter) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1381374734_QuestDetailTaskComponent_GlowFilter2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1381374734_QuestDetailTaskComponent_GlowFilter2 = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuestDetailTaskComponent_GlowFilter2",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuestDetailTaskComponent_GradientEntry1() : GradientEntry
      {
         return this._976409514_QuestDetailTaskComponent_GradientEntry1;
      }
      
      public function set _QuestDetailTaskComponent_GradientEntry1(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._976409514_QuestDetailTaskComponent_GradientEntry1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._976409514_QuestDetailTaskComponent_GradientEntry1 = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuestDetailTaskComponent_GradientEntry1",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuestDetailTaskComponent_GradientEntry2() : GradientEntry
      {
         return this._976409515_QuestDetailTaskComponent_GradientEntry2;
      }
      
      public function set _QuestDetailTaskComponent_GradientEntry2(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._976409515_QuestDetailTaskComponent_GradientEntry2;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuestDetailTaskComponent_GradientEntry2",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._976409515_QuestDetailTaskComponent_GradientEntry2 = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr58);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuestDetailTaskComponent_SolidColorStroke1() : SolidColorStroke
      {
         return this._1920013862_QuestDetailTaskComponent_SolidColorStroke1;
      }
      
      public function set _QuestDetailTaskComponent_SolidColorStroke1(param1:SolidColorStroke) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1920013862_QuestDetailTaskComponent_SolidColorStroke1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuestDetailTaskComponent_SolidColorStroke1",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1920013862_QuestDetailTaskComponent_SolidColorStroke1 = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get depositButton() : MultistateButton
      {
         return this._371311760depositButton;
      }
      
      public function set depositButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._371311760depositButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._371311760depositButton = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get depositProgressBar() : SlimProgressBarComponent
      {
         return this._1347528408depositProgressBar;
      }
      
      public function set depositProgressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1347528408depositProgressBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1347528408depositProgressBar = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositProgressBar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get depositProgressGroup() : HGroup
      {
         return this._2110448212depositProgressGroup;
      }
      
      public function set depositProgressGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2110448212depositProgressGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositProgressGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._2110448212depositProgressGroup = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get depositProgressLabel() : LocaLabel
      {
         return this._2114546377depositProgressLabel;
      }
      
      public function set depositProgressLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2114546377depositProgressLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositProgressLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._2114546377depositProgressLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get rcPriceLabel() : LocaLabel
      {
         return this._538174524rcPriceLabel;
      }
      
      public function set rcPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._538174524rcPriceLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._538174524rcPriceLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcPriceLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get skipButton() : DynamicPlusButton
      {
         return this._319513199skipButton;
      }
      
      public function set skipButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._319513199skipButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._319513199skipButton = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skipButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get taskIcon() : BriskImageDynaLib
      {
         return this._410477666taskIcon;
      }
      
      public function set taskIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._410477666taskIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._410477666taskIcon = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"taskIcon",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get taskLabel() : LinkedText
      {
         return this._162792559taskLabel;
      }
      
      public function set taskLabel(param1:LinkedText) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._162792559taskLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._162792559taskLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"taskLabel",_loc2_,param1));
         addr63:
      }
   }
}

