package net.bigpoint.cityrama.view.constructionLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.ToolTipEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColorStroke;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerMediator;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerStepVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.filters.GlowFilter;
   import spark.primitives.Rect;
   
   public class ConstructionStepDetailComponent extends Group implements IStateClient2
   {
      private var _912060846_ConstructionStepDetailComponent_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _912060848_ConstructionStepDetailComponent_BriskImageDynaLib4:BriskImageDynaLib;
      
      private var _976486878_ConstructionStepDetailComponent_GlowFilter2:GlowFilter;
      
      private var _158433474_ConstructionStepDetailComponent_GradientEntry1:GradientEntry;
      
      private var _158433473_ConstructionStepDetailComponent_GradientEntry2:GradientEntry;
      
      private var _677651186_ConstructionStepDetailComponent_HGroup4:HGroup;
      
      private var _677651185_ConstructionStepDetailComponent_HGroup5:HGroup;
      
      private var _499854830_ConstructionStepDetailComponent_SolidColorStroke1:SolidColorStroke;
      
      private var _122527168durationLabel:LocaLabel;
      
      private var _538174524rcPriceLabel:LocaLabel;
      
      private var _384713305resourceIcon:BriskImageDynaLib;
      
      private var _961487750resourceLabel:LocaLabel;
      
      private var _1101940077runningTimerBar:TimerBarComponent;
      
      private var _399615367runningTimerBarLabel:LocaLabel;
      
      private var _1943111220startButton:MultistateButton;
      
      private var _428266566stepInstantFinishButton:MultistateButton;
      
      private var _2083403412stepInstantFinishLabel:LocaLabel;
      
      private var _1326901128stepLabel:LocaLabel;
      
      private var _410477666taskIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConstructionLayerStepVo;
      
      private var _dataDirty:Boolean;
      
      private var _hasInterval:Boolean;
      
      private var _intervalId:uint;
      
      private var _toolTipDirty:Boolean;
      
      private var _toolTipVisible:Boolean;
      
      private var _toolTipEvent:ToolTipEvent;
      
      public function ConstructionStepDetailComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry1",
                     "name":"color",
                     "value":8639213
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry2",
                     "name":"color",
                     "value":5747938
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GlowFilter2",
                     "name":"color",
                     "value":8648959
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_SolidColorStroke1",
                     "name":"color",
                     "value":1813193
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"styleName",
                     "value":"blueElevenLeft"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"includeInLayout",
                     "value":false
                  })]
               }),new State({
                  "name":"locked",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry1",
                     "name":"color",
                     "value":15527148
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry2",
                     "name":"color",
                     "value":14013905
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GlowFilter2",
                     "name":"color",
                     "value":15790319
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_SolidColorStroke1",
                     "name":"color",
                     "value":13750737
                  }),new SetProperty().initializeFromObject({
                     "target":"taskIcon",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib2",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"styleName",
                     "value":"taskLabelActiveNew"
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"resourceIcon",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"resourceLabel",
                     "name":"styleName",
                     "value":"taskLabelActiveNew"
                  }),new SetProperty().initializeFromObject({
                     "target":"resourceLabel",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib4",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"durationLabel",
                     "name":"alpha",
                     "value":0.4
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"alpha",
                     "value":0.2
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishButton",
                     "name":"alpha",
                     "value":0.2
                  })]
               }),new State({
                  "name":"done",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry1",
                     "name":"color",
                     "value":11197005
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry2",
                     "name":"color",
                     "value":7520562
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GlowFilter2",
                     "name":"color",
                     "value":14090129
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_SolidColorStroke1",
                     "name":"color",
                     "value":8044035
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"resourceLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib4",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib4",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"durationLabel",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"durationLabel",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"rcPriceLabel",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishButton",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishButton",
                     "name":"enabled",
                     "value":false
                  })]
               }),new State({
                  "name":"donePreview",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry1",
                     "name":"color",
                     "value":11197005
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry2",
                     "name":"color",
                     "value":7520562
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GlowFilter2",
                     "name":"color",
                     "value":14090129
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_SolidColorStroke1",
                     "name":"color",
                     "value":8044035
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"resourceLabel",
                     "name":"styleName",
                     "value":"questTaskDone"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib4",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_BriskImageDynaLib4",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"durationLabel",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"durationLabel",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"enabled",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishLabel",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"stepInstantFinishLabel",
                     "name":"includeInLayout",
                     "value":true
                  })]
               }),new State({
                  "name":"running",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry1",
                     "name":"color",
                     "value":8639213
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GradientEntry2",
                     "name":"color",
                     "value":5747938
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_GlowFilter2",
                     "name":"color",
                     "value":8648959
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_SolidColorStroke1",
                     "name":"color",
                     "value":1813193
                  }),new SetProperty().initializeFromObject({
                     "target":"stepLabel",
                     "name":"styleName",
                     "value":"blueElevenLeft"
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup4",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_ConstructionStepDetailComponent_HGroup5",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"startButton",
                     "name":"enabled",
                     "value":false
                  })]
               })];
               addr923:
               return;
               addr81:
            }
         }
         this.percentHeight = 100;
         if(_loc1_)
         {
            this.mxmlContent = [this._ConstructionStepDetailComponent_HGroup1_c(),this._ConstructionStepDetailComponent_HGroup2_c()];
            if(_loc1_)
            {
               this.currentState = "normal";
               if(_loc1_)
               {
               }
            }
            addr74:
            this.addEventListener("removedFromStage",this.___ConstructionStepDetailComponent_Group1_removedFromStage);
            if(_loc1_)
            {
               §§goto(addr81);
            }
            §§goto(addr923);
         }
         this.addEventListener("creationComplete",this.___ConstructionStepDetailComponent_Group1_creationComplete);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr74);
         }
         §§goto(addr923);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr33);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               addr33:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:ConstructionLayerStepVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._data = param1;
            if(_loc3_)
            {
               this._dataDirty = true;
               if(_loc3_ || Boolean(this))
               {
               }
               addr47:
               invalidateProperties();
            }
            §§goto(addr49);
         }
         this.setState();
         if(_loc3_)
         {
            §§goto(addr47);
         }
         addr49:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr74);
         }
         if(this._dataDirty)
         {
            if(_loc2_ || _loc1_)
            {
               this._dataDirty = false;
               if(_loc2_)
               {
                  this.setIcon();
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
            }
            this.setResourceIcon();
            if(_loc2_ || _loc2_)
            {
               this.setStepLabel();
               if(!_loc1_)
               {
                  addr74:
                  this.setStepDetailText();
                  if(_loc2_)
                  {
                     addr78:
                     this.setTimer();
                     if(!_loc1_)
                     {
                        this.setDurationText();
                        if(!_loc1_)
                        {
                           this.startButton.label = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.button");
                           if(_loc2_)
                           {
                           }
                           §§goto(addr113);
                        }
                        §§goto(addr111);
                     }
                  }
                  this.setStepInstantFinishLabel();
                  if(_loc2_ || _loc2_)
                  {
                     addr111:
                     this.setStartButton();
                  }
                  §§goto(addr113);
               }
            }
            §§goto(addr78);
         }
         addr113:
      }
      
      private function setState() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!this._data)
            {
            }
            §§goto(addr245);
         }
         §§push(this._data);
         if(_loc3_)
         {
            §§push(§§pop().state);
            if(_loc3_ || _loc2_)
            {
               var _loc1_:* = §§pop();
               if(_loc3_ || Boolean(this))
               {
                  §§push(ConstructionLayerStepVo.STATE_AVAILABLE);
                  if(_loc3_)
                  {
                     §§push(_loc1_);
                     if(_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(0);
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 addr184:
                              }
                           }
                           else
                           {
                              addr152:
                              §§push(1);
                              if(_loc2_ && _loc1_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(ConstructionLayerStepVo.STATE_RUNNING);
                           if(_loc3_ || _loc2_)
                           {
                           }
                           addr187:
                           if(§§pop() === _loc1_)
                           {
                              addr189:
                              §§push(3);
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                           else
                           {
                              §§push(4);
                           }
                        }
                        §§goto(addr202);
                     }
                     addr168:
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_ && _loc1_)
                        {
                        }
                        §§goto(addr202);
                     }
                     else
                     {
                        §§goto(addr187);
                        §§push(ConstructionLayerStepVo.STATE_UNAVAILABLE);
                     }
                     §§goto(addr189);
                  }
                  §§push(_loc1_);
                  if(!(_loc2_ && _loc3_))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr152);
                        }
                        §§goto(addr202);
                     }
                     else
                     {
                        §§push(ConstructionLayerStepVo.STATE_DONE);
                        if(_loc3_)
                        {
                           §§push(_loc1_);
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr187);
                     }
                  }
                  §§goto(addr168);
               }
               §§push(2);
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr184);
               }
               addr202:
               switch(§§pop())
               {
                  case 0:
                     currentState = "normal";
                     if(_loc2_)
                     {
                        addr45:
                        this._intervalId = setInterval(this.updateCostInterval,1000);
                        if(!_loc2_)
                        {
                           this._hasInterval = true;
                           if(!_loc2_)
                           {
                              addr59:
                           }
                           else
                           {
                              addr66:
                           }
                        }
                        break;
                     }
                     addr211:
                     §§push(this._data);
                     break;
                  case 1:
                     currentState = "running";
                     if(_loc3_)
                     {
                        §§push(this._hasInterval);
                        if(_loc3_)
                        {
                           if(!§§pop())
                           {
                              if(_loc3_ || _loc2_)
                              {
                                 §§goto(addr45);
                              }
                           }
                           §§goto(addr59);
                        }
                        addr228:
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              clearInterval(this._intervalId);
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                        break;
                     }
                     addr242:
                     this._hasInterval = false;
                     break;
                  case 2:
                     currentState = "done";
                     if(!_loc2_)
                     {
                        §§goto(addr66);
                     }
                     §§goto(addr211);
                  case 3:
                     currentState = "locked";
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr211);
                     }
                     §§goto(addr242);
                  default:
                     §§goto(addr211);
               }
               §§goto(addr245);
            }
            §§goto(addr214);
         }
         addr214:
         if(§§pop() != ConstructionLayerStepVo.STATE_RUNNING)
         {
            if(_loc3_)
            {
               §§goto(addr228);
               §§push(this._hasInterval);
            }
            §§goto(addr242);
         }
         addr245:
         §§pop().state;
      }
      
      private function setIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._data)
            {
               if(_loc2_ || _loc1_)
               {
                  addr84:
                  §§push(this.taskIcon);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this._data);
                     if(_loc2_)
                     {
                        §§push(§§pop().icon);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           §§goto(addr99);
                        }
                        §§goto(addr64);
                     }
                     addr64:
                     §§pop().dynaLibName = §§pop();
                     if(_loc1_)
                     {
                     }
                     addr99:
                     if(!_loc1_)
                     {
                        §§push(this.taskIcon);
                        if(!_loc1_)
                        {
                           §§push(this._data);
                        }
                     }
                     return;
                     §§push(§§pop().iconLibName);
                  }
                  §§push("");
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
                  §§pop().dynaLibName = §§pop();
               }
               §§goto(addr99);
            }
            else
            {
               §§push(this.taskIcon);
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr84);
               }
            }
            addr97:
            §§goto(addr84);
            §§push("");
         }
         §§goto(addr97);
         §§push(this.taskIcon);
      }
      
      private function setResourceIcon() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._data)
            {
               if(_loc1_)
               {
                  §§push(this.resourceIcon);
                  if(_loc1_)
                  {
                     §§push(this._data);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(§§pop().resourceIcon);
                        if(_loc1_ || _loc1_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.resourceIcon);
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                        }
                        §§goto(addr75);
                     }
                     addr67:
                     addr75:
                     §§pop().dynaLibName = §§pop();
                     if(_loc1_)
                     {
                     }
                     return;
                     §§push(§§pop().resourceIconLibName);
                  }
                  §§goto(addr67);
                  §§push(this._data);
               }
               §§goto(addr75);
            }
            else
            {
               §§push(this.resourceIcon);
               if(!_loc2_)
               {
                  §§push("");
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc1_)
                     {
                     }
                     §§goto(addr75);
                  }
                  addr97:
                  §§pop().dynaLibName = §§pop();
                  §§goto(addr75);
               }
            }
            addr96:
            §§goto(addr97);
            §§push("");
         }
         §§goto(addr96);
         §§push(this.resourceIcon);
      }
      
      private function stepInstantFinishButton_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            currentState = "donePreview";
            if(_loc3_)
            {
            }
            addr53:
            this.taskIcon.dynaLibName = "gui_popups_questPopup";
            §§goto(addr50);
         }
         §§push(this.taskIcon);
         if(_loc3_)
         {
            §§push("task_checkmark_grey");
            if(!_loc2_)
            {
               §§pop().dynaBmpSourceName = §§pop();
               if(!(_loc2_ && Boolean(this)))
               {
                  addr50:
                  §§goto(addr52);
               }
               §§goto(addr61);
            }
            §§goto(addr53);
         }
         addr52:
         if(_loc3_ || Boolean(param1))
         {
            addr61:
            this.setStepDetailText(true);
         }
      }
      
      private function stepInstantFinishButton_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.setState();
            if(!(_loc3_ && Boolean(this)))
            {
               this.setIcon();
               if(!(_loc3_ && Boolean(this)))
               {
                  this.setStepDetailText();
               }
            }
         }
      }
      
      private function setStepLabel() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         if(!_loc4_)
         {
            §§push(this._data);
            if(_loc3_ || _loc3_)
            {
               if(§§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(this._data);
                     if(_loc4_ && _loc3_)
                     {
                     }
                     addr84:
                     §§push(§§pop().numIndices);
                     if(!_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           addr69:
                           _loc2_ = §§pop();
                           if(!(_loc4_ && _loc3_))
                           {
                              addr79:
                              if(this._data.isUpgrade)
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 addr100:
                                 §§push(this.stepLabel);
                                 if(_loc3_)
                                 {
                                    §§push(LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.step.label.unlock.upgrade.capital"));
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§pop().text = §§pop();
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                    }
                                    addr194:
                                    §§pop().text = §§pop();
                                 }
                                 addr133:
                                 §§push(LocaUtils);
                                 §§push("rcl.booklayer.constructionLayer");
                                 §§push("rcl.booklayer.constructionLayer.step.label.");
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    if(this._data.isUpgrade)
                                    {
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                       addr190:
                                       §§goto(addr194);
                                       §§push(§§pop().getString(§§pop(),§§pop(),[_loc1_,_loc2_]));
                                    }
                                    else
                                    {
                                       §§push("construction");
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          addr180:
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc4_ && Boolean(_loc1_)))
                                          {
                                             §§push(".capital");
                                          }
                                          §§goto(addr190);
                                       }
                                    }
                                    addr189:
                                    §§goto(addr190);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§push("upgrade");
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr180);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr189);
                              }
                              addr131:
                              §§goto(addr133);
                              §§push(this.stepLabel);
                           }
                        }
                     }
                     if(§§pop() == 0)
                     {
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           §§goto(addr100);
                        }
                     }
                     §§goto(addr131);
                  }
                  §§goto(addr84);
                  §§push(_loc1_);
               }
               return;
            }
            §§push(§§pop().stepIndex);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  _loc1_ = §§pop();
                  if(_loc3_)
                  {
                     §§push(this._data);
                     if(!_loc4_)
                     {
                        §§goto(addr84);
                     }
                  }
                  §§goto(addr79);
               }
               §§goto(addr69);
            }
            §§goto(addr84);
         }
      }
      
      private function setStepDetailText(param1:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 1;
         if(!_loc4_)
         {
            §§push(this._data);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(this._data);
                     if(!_loc4_)
                     {
                        §§push(§§pop().progressTarget);
                        if(!_loc4_)
                        {
                           §§push(§§pop());
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              _loc3_ = §§pop();
                              if(_loc5_)
                              {
                                 §§push(int(Math.min(this._data.currentProgress,_loc3_)));
                                 if(!_loc4_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc5_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr229);
                                 }
                              }
                           }
                           §§goto(addr103);
                        }
                        addr99:
                        _loc2_ = §§pop();
                        if(!_loc4_)
                        {
                           addr102:
                           addr103:
                           §§push(§§pop() == _loc3_);
                           if(_loc5_ || Boolean(this))
                           {
                              addr112:
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 if(§§pop())
                                 {
                                    addr157:
                                    if(_loc5_)
                                    {
                                       §§pop();
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§push(this._data);
                                          if(!(_loc4_ && param1))
                                          {
                                             addr194:
                                             §§push(§§pop());
                                             if(!_loc4_)
                                             {
                                                §§push(§§pop());
                                                if(_loc4_)
                                                {
                                                }
                                                addr195:
                                                if(!§§pop())
                                                {
                                                   if(_loc5_ || param1)
                                                   {
                                                      §§pop();
                                                      if(!(_loc4_ && Boolean(_loc3_)))
                                                      {
                                                         addr211:
                                                         §§push(this._data);
                                                      }
                                                      §§goto(addr267);
                                                   }
                                                }
                                                §§push(§§pop());
                                             }
                                             §§goto(addr195);
                                             §§push(§§pop());
                                          }
                                       }
                                    }
                                    §§pop();
                                    if(_loc4_ && param1)
                                    {
                                    }
                                    §§goto(addr267);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr157);
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc5_ || param1)
                              {
                                 §§goto(addr229);
                              }
                              §§goto(addr267);
                           }
                           else
                           {
                              §§push(this.resourceLabel);
                              if(_loc5_)
                              {
                                 §§push("taskLabelActiveNew");
                                 if(_loc5_ || param1)
                                 {
                                    §§goto(addr259);
                                 }
                                 §§goto(addr229);
                              }
                           }
                           addr229:
                           §§push(this.resourceLabel);
                           if(!_loc4_)
                           {
                              §§push("questTaskDone");
                              if(_loc5_)
                              {
                                 §§pop().styleName = §§pop();
                                 if(_loc4_)
                                 {
                                 }
                                 addr267:
                                 §§push(this.resourceLabel);
                              }
                              else
                              {
                                 addr259:
                                 §§pop().styleName = §§pop();
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr267);
                                 }
                              }
                              §§goto(addr282);
                           }
                           §§push(_loc2_ + " / ");
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§pop() + _loc3_);
                           }
                           §§pop().text = §§pop();
                           addr282:
                           return;
                           §§push(_loc2_);
                        }
                        §§goto(addr211);
                     }
                     addr174:
                     §§push(§§pop().state);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(ConstructionLayerStepVo.STATE_AVAILABLE);
                        if(_loc5_)
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc4_ && param1))
                           {
                              §§goto(addr194);
                           }
                           §§goto(addr195);
                        }
                        addr216:
                        §§push(§§pop() == §§pop());
                        if(_loc5_)
                        {
                           §§goto(addr195);
                        }
                        §§goto(addr103);
                     }
                     §§goto(addr216);
                     §§push(ConstructionLayerStepVo.STATE_DONE);
                  }
                  §§push(this._data);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr174);
                  }
               }
               §§push(param1);
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                     }
                     §§goto(addr229);
                  }
                  §§goto(addr102);
               }
               §§goto(addr112);
            }
            §§goto(addr174);
            §§push(§§pop().state);
         }
         §§push(_loc3_);
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(§§pop());
            if(_loc4_ && Boolean(this))
            {
            }
            §§goto(addr103);
         }
         §§goto(addr99);
      }
      
      private function setTimer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(this._data.state == ConstructionLayerStepVo.STATE_RUNNING)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr89);
         }
         this.runningTimerBar.data = this._data.timerBarData;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.runningTimerBarLabel);
            §§push(LocaUtils);
            §§push("rcl.booklayer.constructionLayer");
            §§push("rcl.booklayer.constructionLayer.step.running.");
            if(_loc2_)
            {
               if(this._data.isUpgrade)
               {
                  if(_loc2_)
                  {
                     addr86:
                     §§push("upgrade");
                     if(_loc2_ || _loc1_)
                     {
                        §§push(§§pop());
                     }
                     §§push(§§pop() + §§pop());
                  }
               }
               else
               {
                  §§push("construction");
               }
               §§goto(addr86);
               §§push(§§pop());
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
         }
         addr89:
      }
      
      private function setDurationText() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._data)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr42);
         }
         this.durationLabel.text = LocaUtils.getDuration(this._data.duration / 1000);
         addr42:
      }
      
      private function setStepInstantFinishLabel() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = NaN;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this._data);
            if(!(_loc3_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§push(this._data);
                     if(_loc2_ || _loc2_)
                     {
                        addr90:
                        §§push(§§pop().instantFinishCost);
                        if(_loc2_ || _loc3_)
                        {
                           §§push(§§pop());
                           if(_loc2_)
                           {
                              _loc1_ = §§pop();
                              if(_loc3_)
                              {
                              }
                              addr216:
                              §§push(this.stepInstantFinishButton);
                              if(_loc2_ || Boolean(_loc1_))
                              {
                                 §§push(_loc1_);
                                 if(_loc2_)
                                 {
                                    §§pop().priceToConfirm = §§pop();
                                    if(_loc2_ || Boolean(this))
                                    {
                                       addr238:
                                       if(this._data.state != ConstructionLayerStepVo.STATE_UNAVAILABLE)
                                       {
                                          addr281:
                                          if(_loc2_ || Boolean(this))
                                          {
                                             addr249:
                                             §§push(this.stepInstantFinishButton);
                                             if(_loc2_)
                                             {
                                                §§push(_loc1_);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(this.stepInstantFinishButton);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             addr291:
                                             §§push(false);
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                addr299:
                                                §§pop().showPlus = §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§push(this.stepInstantFinishButton);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(true);
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         §§pop().showSparkle = §§pop();
                                                         if(_loc2_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr339:
                                                      §§push(false);
                                                      if(_loc3_ && Boolean(_loc1_))
                                                      {
                                                      }
                                                   }
                                                   addr358:
                                                   §§pop().includeInLayout = §§pop();
                                                }
                                             }
                                             addr347:
                                             §§pop().visible = §§pop();
                                             if(_loc2_ || Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                    }
                                    addr355:
                                    §§push(this.stepInstantFinishButton);
                                 }
                                 §§push(§§pop() > this._data.rcStock);
                                 if(!_loc3_)
                                 {
                                    addr260:
                                    §§pop().showPlus = §§pop();
                                    if(_loc2_)
                                    {
                                       addr263:
                                       §§push(this.stepInstantFinishButton);
                                       if(!_loc3_)
                                       {
                                          §§push(!this.stepInstantFinishButton.showPlus);
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§pop().showSparkle = §§pop();
                                             if(!_loc3_)
                                             {
                                                §§goto(addr281);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr347);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr339);
                                       }
                                       §§goto(addr358);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr299);
                                 }
                                 §§goto(addr355);
                              }
                              §§goto(addr358);
                              §§push(false);
                           }
                        }
                        §§push(§§pop() == 0);
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr89:
                           §§push(!§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(this.stepInstantFinishLabel);
                              §§push(LocaUtils);
                              §§push("rcl.booklayer.constructionLayer");
                              §§push("rcl.booklayer.constructionLayer.step.instantFinish.");
                              if(_loc2_ || Boolean(this))
                              {
                                 if(this._data.isUpgrade)
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                    addr129:
                                    §§pop().text = §§pop().getString(§§pop(),§§pop(),[_loc1_]);
                                    if(_loc2_)
                                    {
                                       §§push(this.stepInstantFinishButton);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(LocaUtils);
                                          §§push("rcl.booklayer.constructionLayer");
                                          §§push("rcl.booklayer.constructionLayer.button.tooltip.instantFinishStep.");
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             if(this._data.isUpgrade)
                                             {
                                                if(_loc2_ || Boolean(this))
                                                {
                                                }
                                                addr185:
                                                §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),[_loc1_]);
                                                if(!_loc3_)
                                                {
                                                   §§push(this.stepInstantFinishButton);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(true);
                                                      if(_loc2_)
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr260);
                                                   }
                                                   §§goto(addr291);
                                                }
                                                §§goto(addr249);
                                             }
                                             else
                                             {
                                                §§push("construction");
                                             }
                                             addr183:
                                             §§goto(addr185);
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§push("upgrade");
                                          if(!(_loc3_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop());
                                          }
                                          else
                                          {
                                             §§goto(addr183);
                                          }
                                          §§goto(addr183);
                                       }
                                       addr205:
                                       §§push(true);
                                       if(!_loc3_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(!(_loc3_ && Boolean(_loc1_)))
                                          {
                                             §§goto(addr216);
                                          }
                                       }
                                       §§goto(addr299);
                                    }
                                    §§push(this.stepInstantFinishButton);
                                    if(_loc2_)
                                    {
                                       §§goto(addr205);
                                    }
                                 }
                                 else
                                 {
                                    §§push("construction");
                                 }
                                 addr127:
                                 §§goto(addr129);
                                 §§push(§§pop() + §§pop());
                              }
                              §§push("upgrade");
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                              }
                              else
                              {
                                 §§goto(addr127);
                              }
                              §§goto(addr127);
                           }
                           §§goto(addr263);
                        }
                        else
                        {
                           §§push(this.stepInstantFinishButton);
                           if(_loc2_ || _loc3_)
                           {
                              §§goto(addr339);
                           }
                        }
                        §§goto(addr216);
                     }
                  }
               }
               return;
            }
            addr66:
            §§push(§§pop().displayInstantButton);
            if(!_loc3_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr90);
               }
               §§pop();
               if(_loc2_)
               {
                  §§goto(addr90);
                  §§push(_loc1_);
               }
               §§goto(addr129);
            }
            §§goto(addr89);
         }
         §§push(this._data);
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr238);
      }
      
      private function setStartButton() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = 0;
         var _loc2_:* = 1;
         if(_loc4_)
         {
            §§push(this._data);
            if(!_loc3_)
            {
               §§push(§§pop());
               if(_loc4_ || Boolean(_loc1_))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr64);
               }
               §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§push(this._data);
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr69);
               }
               §§goto(addr67);
            }
            addr64:
            if(§§pop())
            {
               if(!_loc3_)
               {
                  addr69:
                  addr67:
                  §§push(this._data.progressTarget);
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                     addr102:
                     _loc1_ = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        addr110:
                        this.startButton.enabled = _loc1_ >= _loc2_;
                     }
                  }
                  _loc2_ = §§pop();
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr110);
               }
            }
            return;
            §§push(§§pop().state == ConstructionLayerStepVo.STATE_AVAILABLE);
         }
         §§goto(addr102);
         §§push(int(Math.min(this._data.currentProgress,_loc2_)));
      }
      
      private function startButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.startButton.enabled = false;
            if(_loc3_)
            {
            }
            §§goto(addr29);
         }
         dispatchEvent(new Event(ConstructionLayerMediator.START_STEP_NORMAL,true,true));
         addr29:
      }
      
      private function stepInstantFinishButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.stepInstantFinishButton.enabled = false;
            if(!_loc3_)
            {
               this.startButton.enabled = false;
               if(_loc3_)
               {
               }
            }
            dispatchEvent(new Event(ConstructionLayerMediator.INSTANT_FINISH_STEP,true,true));
         }
      }
      
      private function updateCostInterval() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._data.instantFinishCost);
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._data);
            §§push(this._data.currentTime);
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop() + 1000);
            }
            §§pop().currentTime = §§pop();
            if(!(_loc2_ && _loc1_))
            {
               this.setStepInstantFinishLabel();
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            addr80:
            this._toolTipDirty = true;
            if(!_loc2_)
            {
               §§goto(addr85);
            }
            §§goto(addr95);
         }
         if(_loc1_ != this._data.instantFinishCost)
         {
            if(_loc3_)
            {
               §§goto(addr80);
            }
            §§goto(addr85);
         }
         addr85:
         if(this._toolTipVisible)
         {
            if(_loc3_ || _loc1_)
            {
               addr95:
               this.toolTipShowHandler(this._toolTipEvent);
            }
         }
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._hasInterval)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr29);
         }
         clearInterval(this._intervalId);
         addr29:
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.stepInstantFinishButton);
            if(!_loc3_)
            {
               §§pop().addEventListener(ToolTipEvent.TOOL_TIP_SHOW,this.toolTipShowHandler);
               if(_loc2_ || _loc3_)
               {
                  §§push(this.stepInstantFinishButton);
               }
            }
            §§pop().addEventListener(ToolTipEvent.TOOL_TIP_HIDE,this.toolTipHideHandler);
         }
      }
      
      protected function toolTipHideHandler(param1:ToolTipEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._toolTipVisible = false;
         }
      }
      
      private function toolTipShowHandler(param1:ToolTipEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = NaN;
         if(_loc4_ || _loc3_)
         {
            this._toolTipVisible = true;
            if(!_loc5_)
            {
               this._toolTipEvent = param1;
               if(_loc4_)
               {
                  if(this._toolTipDirty)
                  {
                     if(_loc4_ || _loc3_)
                     {
                        §§push(this._data.instantFinishCost);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            param1.toolTip.text = this.stepInstantFinishButton.toolTip = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.button.tooltip.instantFinishStep." + (this._data.isUpgrade ? "upgrade" : "construction"),[_loc2_]);
         }
      }
      
      private function _ConstructionStepDetailComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.minHeight = 1;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.maxHeight = 268;
                     if(_loc2_)
                     {
                        _loc1_.minWidth = 1;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.gap = 0;
                           if(!_loc3_)
                           {
                              _loc1_.filters = [this._ConstructionStepDetailComponent_GlowFilter1_c(),this._ConstructionStepDetailComponent_DropShadowFilter1_c()];
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr109);
                  }
                  addr106:
                  _loc1_.document = this;
                  §§goto(addr109);
               }
               _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_Group2_c(),this._ConstructionStepDetailComponent_Rect3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr109);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr106);
            }
         }
         addr109:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GlowFilter1_c() : GlowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GlowFilter = new GlowFilter();
         if(_loc2_ || _loc2_)
         {
            _loc1_.inner = false;
            if(_loc2_ || _loc3_)
            {
               _loc1_.strength = 1;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr81);
            }
            §§goto(addr68);
         }
         _loc1_.blurX = 1;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr68:
            _loc1_.blurY = 1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.color = 16777215;
            }
            §§goto(addr81);
         }
         addr81:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc2_ || _loc3_)
         {
            _loc1_.angle = 90;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.distance = 1;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.strength = 4;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.alpha = 0.4;
               if(_loc2_ || _loc2_)
               {
               }
            }
            _loc1_.color = 0;
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 60;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr67);
            }
            _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_Rect1_c(),this._ConstructionStepDetailComponent_Rect2_c()];
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr67);
            }
         }
         addr67:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.left = 3;
            if(_loc3_)
            {
               _loc1_.right = 1;
               if(_loc3_)
               {
                  _loc1_.top = 1;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 1;
                     if(!_loc2_)
                     {
                        _loc1_.bottomLeftRadiusX = 10;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr109:
                        _loc1_.fill = this._ConstructionStepDetailComponent_LinearGradient1_c();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr131);
                     }
                  }
                  §§goto(addr127);
               }
               §§goto(addr115);
            }
            _loc1_.bottomLeftRadiusY = 10;
            if(_loc3_)
            {
               _loc1_.topLeftRadiusX = 10;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.topLeftRadiusY = 10;
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                  }
                  addr87:
                  _loc1_.minHeight = 1;
                  if(_loc3_)
                  {
                     _loc1_.maxHeight = 268;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr127);
               }
            }
         }
         _loc1_.width = 60;
         if(_loc3_)
         {
            §§goto(addr87);
         }
         addr115:
         _loc1_.filters = [this._ConstructionStepDetailComponent_GlowFilter2_i()];
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr127:
            _loc1_.initialized(this,null);
            §§goto(addr131);
         }
         addr131:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!_loc2_)
         {
            _loc1_.rotation = 90;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.entries = [this._ConstructionStepDetailComponent_GradientEntry1_i(),this._ConstructionStepDetailComponent_GradientEntry2_i()];
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GradientEntry1_i() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc2_)
         {
            this._ConstructionStepDetailComponent_GradientEntry1 = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_GradientEntry1",this._ConstructionStepDetailComponent_GradientEntry1);
         addr38:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GradientEntry2_i() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && Boolean(this)))
         {
            this._ConstructionStepDetailComponent_GradientEntry2 = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_GradientEntry2",this._ConstructionStepDetailComponent_GradientEntry2);
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GlowFilter2_i() : GlowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GlowFilter = new GlowFilter();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.inner = true;
            if(_loc2_)
            {
            }
            §§goto(addr34);
         }
         _loc1_.strength = 1;
         if(_loc2_)
         {
            §§goto(addr34);
         }
         addr34:
         _loc1_.quality = 3;
         if(_loc2_ || _loc2_)
         {
            _loc1_.blurX = 6;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.blurY = 6;
               if(_loc2_ || _loc2_)
               {
               }
               addr88:
               BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_GlowFilter2",this._ConstructionStepDetailComponent_GlowFilter2);
            }
            this._ConstructionStepDetailComponent_GlowFilter2 = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr88);
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_Rect2_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.left = 2;
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                     _loc1_.bottom = 0;
                     if(!_loc3_)
                     {
                        _loc1_.bottomLeftRadiusX = 10;
                        if(_loc2_)
                        {
                        }
                     }
                     _loc1_.bottomLeftRadiusY = 10;
                     if(_loc2_)
                     {
                     }
                     addr129:
                     _loc1_.initialized(this,null);
                  }
                  §§goto(addr133);
               }
               addr71:
               _loc1_.topLeftRadiusY = 10;
               if(_loc2_ || _loc3_)
               {
               }
               addr91:
               _loc1_.width = 60;
               if(!_loc3_)
               {
                  _loc1_.minHeight = 1;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr123);
               }
               _loc1_.maxHeight = 268;
               if(!(_loc3_ && _loc3_))
               {
                  addr123:
                  _loc1_.stroke = this._ConstructionStepDetailComponent_SolidColorStroke1_i();
                  if(!_loc3_)
                  {
                     §§goto(addr129);
                  }
                  §§goto(addr133);
               }
               §§goto(addr129);
            }
            §§goto(addr81);
         }
         _loc1_.topLeftRadiusX = 10;
         if(_loc2_)
         {
            §§goto(addr71);
         }
         addr81:
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr91);
         }
         addr133:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_SolidColorStroke1_i() : SolidColorStroke
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.weight = 1;
            if(!_loc3_)
            {
               this._ConstructionStepDetailComponent_SolidColorStroke1 = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_SolidColorStroke1",this._ConstructionStepDetailComponent_SolidColorStroke1);
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_Rect3_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.left = 3;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 1;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 1;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 1;
                     if(!_loc2_)
                     {
                        _loc1_.bottomRightRadiusX = 10;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr125:
                  _loc1_.initialized(this,null);
                  §§goto(addr129);
               }
               addr77:
               _loc1_.topRightRadiusY = 10;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_)
                     {
                        addr97:
                        _loc1_.minHeight = 1;
                        if(!_loc2_)
                        {
                           _loc1_.maxHeight = 268;
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr129:
                  return _loc1_;
               }
               _loc1_.fill = this._ConstructionStepDetailComponent_LinearGradient2_c();
               if(_loc3_)
               {
               }
               §§goto(addr125);
            }
            addr67:
            _loc1_.topRightRadiusX = 10;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.bottomRightRadiusY = 10;
         if(!_loc2_)
         {
            §§goto(addr67);
         }
         §§goto(addr97);
      }
      
      private function _ConstructionStepDetailComponent_LinearGradient2_c() : LinearGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc2_ || _loc2_)
         {
            _loc1_.rotation = 90;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.entries = [this._ConstructionStepDetailComponent_GradientEntry3_c(),this._ConstructionStepDetailComponent_GradientEntry4_c()];
         addr48:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GradientEntry3_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc3_)
         {
            _loc1_.color = 16777215;
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_GradientEntry4_c() : GradientEntry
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
      
      private function _ConstructionStepDetailComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr53);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            addr53:
            _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_Group3_c(),this._ConstructionStepDetailComponent_VGroup1_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr72:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _ConstructionStepDetailComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 60;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc3_)
               {
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr76);
            }
            §§goto(addr73);
         }
         _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_BriskImageDynaLib1_i(),this._ConstructionStepDetailComponent_BriskImageDynaLib2_i()];
         if(!_loc2_)
         {
            §§goto(addr63);
         }
         addr73:
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "taskIcon";
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
            this.taskIcon = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"taskIcon",this.taskIcon);
         addr74:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = -10;
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.dynaLibName = "gui_popups_questPopup";
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.dynaBmpSourceName = "icon_locked";
                        if(!_loc3_)
                        {
                           _loc1_.id = "_ConstructionStepDetailComponent_BriskImageDynaLib2";
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr93:
                        _loc1_.document = this;
                        if(!_loc3_)
                        {
                           addr98:
                           this._ConstructionStepDetailComponent_BriskImageDynaLib2 = _loc1_;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr109);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr93);
                  }
               }
               §§goto(addr98);
            }
         }
         BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_BriskImageDynaLib2",this._ConstructionStepDetailComponent_BriskImageDynaLib2);
         addr109:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            addr79:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_HGroup3_c()];
         if(_loc3_)
         {
         }
         §§goto(addr66);
      }
      
      private function _ConstructionStepDetailComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.verticalAlign = "bottom";
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
            _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_VGroup2_c(),this._ConstructionStepDetailComponent_HGroup6_c()];
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 280;
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.gap = 5;
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                     _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_LocaLabel1_i(),this._ConstructionStepDetailComponent_HGroup4_i(),this._ConstructionStepDetailComponent_HGroup5_i()];
                     addr67:
                     if(_loc3_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.minHeight = 40;
                  if(!_loc2_)
                  {
                     §§goto(addr67);
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
               _loc1_.id = "stepLabel";
               if(_loc3_ || _loc2_)
               {
               }
               addr69:
               this.stepLabel = _loc1_;
               if(_loc3_)
               {
                  addr74:
                  BindingManager.executeBindings(this,"stepLabel",this.stepLabel);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr69);
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 2;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 28;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr112);
                  }
               }
               this._ConstructionStepDetailComponent_HGroup4 = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr112);
            }
            §§goto(addr106);
         }
         _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_BriskImageDynaLib3_i(),this._ConstructionStepDetailComponent_LocaLabel2_i(),this._ConstructionStepDetailComponent_BriskImageDynaLib4_i(),this._ConstructionStepDetailComponent_LocaLabel3_i()];
         if(!_loc3_)
         {
            _loc1_.id = "_ConstructionStepDetailComponent_HGroup4";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr79);
            }
         }
         addr106:
         BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_HGroup4",this._ConstructionStepDetailComponent_HGroup4);
         addr112:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr47);
         }
         _loc1_.id = "resourceIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         addr47:
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr64:
            this.resourceIcon = _loc1_;
            if(_loc3_ || _loc3_)
            {
               BindingManager.executeBindings(this,"resourceIcon",this.resourceIcon);
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.minWidth = 110;
               if(_loc2_)
               {
               }
               §§goto(addr58);
            }
            _loc1_.id = "resourceLabel";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr63);
            }
            §§goto(addr58);
         }
         BindingManager.executeBindings(this,"resourceLabel",this.resourceLabel);
         addr58:
         _loc1_.document = this;
         if(_loc2_)
         {
            addr63:
            this.resourceLabel = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "_ConstructionStepDetailComponent_BriskImageDynaLib4";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         this._ConstructionStepDetailComponent_BriskImageDynaLib4 = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_BriskImageDynaLib4",this._ConstructionStepDetailComponent_BriskImageDynaLib4);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "taskLabelActiveNew";
            if(!_loc3_)
            {
               _loc1_.id = "durationLabel";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr68);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr68);
         }
         addr68:
         this.durationLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
            BindingManager.executeBindings(this,"durationLabel",this.durationLabel);
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 5;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.height = 28;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_TimerBarComponent1_i(),this._ConstructionStepDetailComponent_LocaLabel4_i()];
                     if(_loc2_)
                     {
                     }
                     addr76:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr93:
                        this._ConstructionStepDetailComponent_HGroup5 = _loc1_;
                        if(_loc3_ || _loc3_)
                        {
                           addr103:
                           BindingManager.executeBindings(this,"_ConstructionStepDetailComponent_HGroup5",this._ConstructionStepDetailComponent_HGroup5);
                        }
                     }
                  }
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr103);
               }
               §§goto(addr93);
            }
            _loc1_.id = "_ConstructionStepDetailComponent_HGroup5";
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr71);
            }
            §§goto(addr103);
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_)
         {
            _loc1_.width = 140;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.showBoostButton = false;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr56);
            }
            _loc1_.id = "runningTimerBar";
            if(_loc2_ || _loc3_)
            {
               addr56:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr78);
            }
            addr78:
            this.runningTimerBar = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr88:
               BindingManager.executeBindings(this,"runningTimerBar",this.runningTimerBar);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         §§goto(addr88);
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "taskLabelActiveNew";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "runningTimerBarLabel";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr83:
                     BindingManager.executeBindings(this,"runningTimerBarLabel",this.runningTimerBarLabel);
                  }
                  addr73:
                  this.runningTimerBarLabel = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr83);
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr73);
         }
         §§goto(addr83);
      }
      
      private function _ConstructionStepDetailComponent_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_Group4_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr86);
            }
         }
         addr86:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.width = 170;
            if(_loc2_)
            {
               _loc1_.height = 40;
               if(_loc3_ && _loc3_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr72:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_HGroup7_c(),this._ConstructionStepDetailComponent_HGroup8_c()];
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr67);
            }
            §§goto(addr72);
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_LocaLabel5_i()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_)
         {
            _loc1_.styleName = "rcTextnew";
            if(_loc2_)
            {
            }
            addr94:
            BindingManager.executeBindings(this,"rcPriceLabel",this.rcPriceLabel);
            §§goto(addr100);
         }
         _loc1_.maxWidth = 116;
         if(!_loc2_)
         {
            _loc1_.maxHeight = 36;
            if(_loc3_)
            {
               _loc1_.minWidth = 1;
               if(_loc3_)
               {
                  _loc1_.minHeight = 1;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.id = "rcPriceLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr94);
         }
         this.rcPriceLabel = _loc1_;
         if(_loc3_)
         {
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_HGroup8_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.mxmlContent = [this._ConstructionStepDetailComponent_MultistateButton1_i(),this._ConstructionStepDetailComponent_LocaLabel6_i(),this._ConstructionStepDetailComponent_MultistateButton2_i()];
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _ConstructionStepDetailComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 124;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr101);
            }
         }
         _loc1_.addEventListener("click",this.__startButton_click);
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "startButton";
            if(_loc2_)
            {
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr86:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr96:
                  this.startButton = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr101);
                  }
               }
               §§goto(addr101);
            }
            addr101:
            BindingManager.executeBindings(this,"startButton",this.startButton);
            return _loc1_;
         }
         §§goto(addr96);
      }
      
      public function __startButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.startButton_clickHandler(param1);
         }
      }
      
      private function _ConstructionStepDetailComponent_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc2_)
            {
               _loc1_.width = 124;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.maxWidth = 124;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr77:
                     _loc1_.id = "stepInstantFinishLabel";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr99:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr114:
               BindingManager.executeBindings(this,"stepInstantFinishLabel",this.stepInstantFinishLabel);
               §§goto(addr120);
            }
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               _loc1_.styleName = "blueThirteenCenter";
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr77);
               }
               §§goto(addr99);
            }
            addr120:
            return _loc1_;
         }
         this.stepInstantFinishLabel = _loc1_;
         if(_loc3_ || _loc2_)
         {
         }
         §§goto(addr114);
      }
      
      private function _ConstructionStepDetailComponent_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.useConfirmation = true;
               if(_loc3_ && _loc3_)
               {
               }
               addr97:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     addr102:
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr135);
               }
               this.stepInstantFinishButton = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  addr129:
                  BindingManager.executeBindings(this,"stepInstantFinishButton",this.stepInstantFinishButton);
               }
               §§goto(addr135);
            }
            _loc1_.imageNameLeft = "dd_button_icon";
            if(!_loc3_)
            {
               _loc1_.libNameLeft = "gui_resources_icons";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.showSparkle = true;
                  if(_loc2_)
                  {
                     _loc1_.addEventListener("rollOver",this.__stepInstantFinishButton_rollOver);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr129);
                  }
                  §§goto(addr135);
               }
               §§goto(addr102);
            }
            addr92:
            _loc1_.id = "stepInstantFinishButton";
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.addEventListener("rollOut",this.__stepInstantFinishButton_rollOut);
         if(!_loc3_)
         {
            _loc1_.addEventListener("click",this.__stepInstantFinishButton_click);
            if(_loc3_)
            {
            }
            addr135:
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      public function __stepInstantFinishButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.stepInstantFinishButton_rollOverHandler(param1);
         }
      }
      
      public function __stepInstantFinishButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.stepInstantFinishButton_rollOutHandler(param1);
         }
      }
      
      public function __stepInstantFinishButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.stepInstantFinishButton_clickHandler(param1);
         }
      }
      
      public function ___ConstructionStepDetailComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___ConstructionStepDetailComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.removedFromStageHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_BriskImageDynaLib2() : BriskImageDynaLib
      {
         return this._912060846_ConstructionStepDetailComponent_BriskImageDynaLib2;
      }
      
      public function set _ConstructionStepDetailComponent_BriskImageDynaLib2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._912060846_ConstructionStepDetailComponent_BriskImageDynaLib2;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._912060846_ConstructionStepDetailComponent_BriskImageDynaLib2 = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_BriskImageDynaLib2",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_BriskImageDynaLib4() : BriskImageDynaLib
      {
         return this._912060848_ConstructionStepDetailComponent_BriskImageDynaLib4;
      }
      
      public function set _ConstructionStepDetailComponent_BriskImageDynaLib4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._912060848_ConstructionStepDetailComponent_BriskImageDynaLib4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._912060848_ConstructionStepDetailComponent_BriskImageDynaLib4 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_BriskImageDynaLib4",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_GlowFilter2() : GlowFilter
      {
         return this._976486878_ConstructionStepDetailComponent_GlowFilter2;
      }
      
      public function set _ConstructionStepDetailComponent_GlowFilter2(param1:GlowFilter) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._976486878_ConstructionStepDetailComponent_GlowFilter2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._976486878_ConstructionStepDetailComponent_GlowFilter2 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_GlowFilter2",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_GradientEntry1() : GradientEntry
      {
         return this._158433474_ConstructionStepDetailComponent_GradientEntry1;
      }
      
      public function set _ConstructionStepDetailComponent_GradientEntry1(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._158433474_ConstructionStepDetailComponent_GradientEntry1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._158433474_ConstructionStepDetailComponent_GradientEntry1 = param1;
                  if(_loc3_ && Boolean(_loc2_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_GradientEntry1",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_GradientEntry2() : GradientEntry
      {
         return this._158433473_ConstructionStepDetailComponent_GradientEntry2;
      }
      
      public function set _ConstructionStepDetailComponent_GradientEntry2(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._158433473_ConstructionStepDetailComponent_GradientEntry2;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_GradientEntry2",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._158433473_ConstructionStepDetailComponent_GradientEntry2 = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_HGroup4() : HGroup
      {
         return this._677651186_ConstructionStepDetailComponent_HGroup4;
      }
      
      public function set _ConstructionStepDetailComponent_HGroup4(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._677651186_ConstructionStepDetailComponent_HGroup4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._677651186_ConstructionStepDetailComponent_HGroup4 = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_HGroup4",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_HGroup5() : HGroup
      {
         return this._677651185_ConstructionStepDetailComponent_HGroup5;
      }
      
      public function set _ConstructionStepDetailComponent_HGroup5(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._677651185_ConstructionStepDetailComponent_HGroup5;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._677651185_ConstructionStepDetailComponent_HGroup5 = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_HGroup5",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ConstructionStepDetailComponent_SolidColorStroke1() : SolidColorStroke
      {
         return this._499854830_ConstructionStepDetailComponent_SolidColorStroke1;
      }
      
      public function set _ConstructionStepDetailComponent_SolidColorStroke1(param1:SolidColorStroke) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._499854830_ConstructionStepDetailComponent_SolidColorStroke1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._499854830_ConstructionStepDetailComponent_SolidColorStroke1 = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ConstructionStepDetailComponent_SolidColorStroke1",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get durationLabel() : LocaLabel
      {
         return this._122527168durationLabel;
      }
      
      public function set durationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._122527168durationLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"durationLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._122527168durationLabel = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr54);
         }
         §§goto(addr65);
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._538174524rcPriceLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcPriceLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get resourceIcon() : BriskImageDynaLib
      {
         return this._384713305resourceIcon;
      }
      
      public function set resourceIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._384713305resourceIcon;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._384713305resourceIcon = param1;
                  if(_loc3_ || _loc3_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resourceIcon",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get resourceLabel() : LocaLabel
      {
         return this._961487750resourceLabel;
      }
      
      public function set resourceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._961487750resourceLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._961487750resourceLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resourceLabel",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get runningTimerBar() : TimerBarComponent
      {
         return this._1101940077runningTimerBar;
      }
      
      public function set runningTimerBar(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1101940077runningTimerBar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1101940077runningTimerBar = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runningTimerBar",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get runningTimerBarLabel() : LocaLabel
      {
         return this._399615367runningTimerBarLabel;
      }
      
      public function set runningTimerBarLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._399615367runningTimerBarLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._399615367runningTimerBarLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runningTimerBarLabel",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get startButton() : MultistateButton
      {
         return this._1943111220startButton;
      }
      
      public function set startButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1943111220startButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1943111220startButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startButton",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepInstantFinishButton() : MultistateButton
      {
         return this._428266566stepInstantFinishButton;
      }
      
      public function set stepInstantFinishButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._428266566stepInstantFinishButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._428266566stepInstantFinishButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepInstantFinishButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get stepInstantFinishLabel() : LocaLabel
      {
         return this._2083403412stepInstantFinishLabel;
      }
      
      public function set stepInstantFinishLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2083403412stepInstantFinishLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2083403412stepInstantFinishLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepInstantFinishLabel",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepLabel() : LocaLabel
      {
         return this._1326901128stepLabel;
      }
      
      public function set stepLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1326901128stepLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1326901128stepLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepLabel",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get taskIcon() : BriskImageDynaLib
      {
         return this._410477666taskIcon;
      }
      
      public function set taskIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._410477666taskIcon;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._410477666taskIcon = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"taskIcon",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

