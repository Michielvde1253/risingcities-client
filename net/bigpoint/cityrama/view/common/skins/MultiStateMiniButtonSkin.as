package net.bigpoint.cityrama.view.common.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.StateChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class MultiStateMiniButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _738169824iconLeft:BriskImageDynaLib;
      
      private var _1402767069iconRight:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _263713807overlayGroup:HGroup;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MultistateButton;
      
      public function MultiStateMiniButtonSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.cacheAsBitmap = true;
                  if(_loc1_)
                  {
                     this.mxmlContent = [this._MultiStateMiniButtonSkin_HGroup1_c(),this._MultiStateMiniButtonSkin_HGroup2_i(),this._MultiStateMiniButtonSkin_HGroup3_c(),this._MultiStateMiniButtonSkin_BriskImageDynaLib9_i()];
                     if(_loc2_ && _loc1_)
                     {
                     }
                  }
                  §§goto(addr135);
               }
               §§goto(addr73);
            }
            this.currentState = "up";
            if(!(_loc2_ && _loc2_))
            {
               addr73:
               this.addEventListener("currentStateChange",this.___MultiStateMiniButtonSkin_SparkSkin1_currentStateChange);
               if(_loc1_ || Boolean(this))
               {
                  this.addEventListener("creationComplete",this.___MultiStateMiniButtonSkin_SparkSkin1_creationComplete);
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               §§goto(addr135);
            }
         }
         states = [new State({
            "name":"up",
            "overrides":[]
         }),new State({
            "name":"down",
            "overrides":[]
         }),new State({
            "name":"over",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr135:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            TweenMax.to(this.labelDisplay,1,{"dropShadowFilter":{
               "color":0,
               "alpha":1,
               "blurX":3,
               "blurY":3,
               "distance":0
            }});
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr77);
         }
         TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":1}});
         if(_loc2_)
         {
            TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":1}});
         }
         addr77:
      }
      
      private function handleCurrentStateChange() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":1}});
            if(_loc3_ || _loc3_)
            {
               TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":1}});
            }
         }
         var _loc1_:§--UNKNOWN--§ = currentState;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push("up");
            if(_loc3_ || _loc2_)
            {
               if(§§pop() === _loc1_)
               {
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(!(_loc3_ || Boolean(_loc1_)))
                     {
                        addr247:
                     }
                  }
               }
               else
               {
                  §§push("over");
                  if(_loc3_)
                  {
                  }
                  addr216:
                  if(§§pop() === _loc1_)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr232:
                        §§push(2);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  else
                  {
                     addr237:
                     if("disabled" !== _loc1_)
                     {
                        §§push(4);
                     }
                  }
               }
               §§goto(addr252);
               §§goto(addr252);
            }
            if(§§pop() === _loc1_)
            {
               if(_loc2_ && Boolean(this))
               {
                  §§goto(addr232);
               }
            }
            else
            {
               §§push("down");
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr216);
               }
               §§goto(addr237);
            }
            §§goto(addr252);
         }
         §§push(1);
         if(_loc2_ && _loc3_)
         {
            §§goto(addr247);
         }
         addr252:
         switch(§§pop())
         {
            case 0:
               TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorUp")});
               if(_loc3_ || _loc3_)
               {
                  break;
               }
               addr98:
               break;
            case 1:
               TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorOver")});
               if(_loc2_ && _loc2_)
               {
               }
               break;
            case 2:
               TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDown")});
               if(_loc2_)
               {
                  addr142:
                  TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":0}});
                  if(_loc3_)
                  {
                     addr154:
                  }
                  break;
               }
               §§goto(addr98);
               break;
            case 3:
               TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDisabled")});
               if(_loc3_ || Boolean(_loc1_))
               {
                  TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":0}});
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr142);
                  }
                  break;
               }
               §§goto(addr154);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this.sparkle);
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
               §§goto(addr59);
            }
            if(this.hostComponent.showSparkle)
            {
               if(!_loc1_)
               {
                  §§push(this.sparkle);
                  if(_loc2_)
                  {
                     §§push(true);
                     if(!_loc1_)
                     {
                        §§pop().includeInLayout = §§pop();
                        if(!_loc1_)
                        {
                           §§push(this.sparkle);
                           if(!_loc1_)
                           {
                              addr59:
                              §§push(true);
                              if(_loc2_)
                              {
                                 addr62:
                                 §§pop().visible = §§pop();
                                 if(_loc2_ || Boolean(this))
                                 {
                                    addr70:
                                 }
                                 §§goto(addr104);
                              }
                              else
                              {
                                 addr90:
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                              }
                              §§goto(addr104);
                           }
                        }
                        §§goto(addr70);
                     }
                     §§goto(addr62);
                  }
                  else
                  {
                     addr87:
                     §§push(false);
                     if(_loc2_)
                     {
                        §§goto(addr90);
                     }
                  }
                  §§goto(addr101);
               }
            }
            else
            {
               §§push(this.sparkle);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr87);
               }
            }
            addr100:
            addr101:
            §§pop().visible = §§pop();
            if(!_loc1_)
            {
               §§goto(addr104);
            }
            addr104:
            this.handleCurrentStateChange();
            return;
            §§push(false);
         }
         §§goto(addr100);
         §§push(this.sparkle);
      }
      
      private function _MultiStateMiniButtonSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr123);
            }
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr110);
               }
            }
         }
         _loc1_.mxmlContent = [this._MultiStateMiniButtonSkin_BriskImageDynaLib1_c(),this._MultiStateMiniButtonSkin_BriskImageDynaLib2_c(),this._MultiStateMiniButtonSkin_BriskImageDynaLib3_c()];
         if(_loc3_)
         {
            addr110:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr123);
         }
         addr123:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "button_27px_left";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr63:
               _loc1_.document = this;
               §§goto(addr66);
            }
         }
         _loc1_.dynaBmpSourceName = "button_27px_middle";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr66:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "button_27px_right";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.gap = 0;
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.verticalAlign = "middle";
                           if(!_loc3_)
                           {
                              _loc1_.blendMode = "overlay";
                              if(_loc3_)
                              {
                              }
                              addr112:
                              if(!_loc1_.document)
                              {
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    _loc1_.document = this;
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                              this.overlayGroup = _loc1_;
                              if(_loc2_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                     addr107:
                     _loc1_.id = "overlayGroup";
                     if(_loc2_)
                     {
                        §§goto(addr112);
                     }
                  }
                  BindingManager.executeBindings(this,"overlayGroup",this.overlayGroup);
               }
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
            }
            §§goto(addr155);
         }
         _loc1_.mxmlContent = [this._MultiStateMiniButtonSkin_BriskImageDynaLib4_c(),this._MultiStateMiniButtonSkin_BriskImageDynaLib5_c(),this._MultiStateMiniButtonSkin_BriskImageDynaLib6_c()];
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr107);
         }
         addr155:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "button_27px_left";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr67);
               }
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr66);
            }
         }
         _loc1_.dynaBmpSourceName = "button_27px_middle";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "button_27px_right";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.left = 0;
               if(_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr93);
               }
               addr90:
               _loc1_.document = this;
               §§goto(addr93);
            }
            _loc1_.right = 0;
            if(!_loc2_)
            {
               _loc1_.gap = 10;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr90);
         }
         _loc1_.mxmlContent = [this._MultiStateMiniButtonSkin_BriskImageDynaLib7_i(),this._MultiStateMiniButtonSkin_LocaLabel1_i(),this._MultiStateMiniButtonSkin_BriskImageDynaLib8_i()];
         if(_loc3_)
         {
            addr85:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.visible = false;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "iconLeft";
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr57:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr74:
                  this.iconLeft = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr90);
               }
               BindingManager.executeBindings(this,"iconLeft",this.iconLeft);
               addr90:
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _MultiStateMiniButtonSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "multistate";
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.id = "labelDisplay";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr73);
         }
         addr56:
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr73:
            this.labelDisplay = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            }
         }
         return _loc1_;
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(_loc3_)
               {
               }
               §§goto(addr47);
            }
            _loc1_.id = "iconRight";
            if(_loc3_)
            {
               addr47:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr85);
               }
               this.iconRight = _loc1_;
               if(!(_loc2_ && _loc3_))
               {
                  addr79:
                  BindingManager.executeBindings(this,"iconRight",this.iconRight);
               }
               §§goto(addr85);
            }
            addr85:
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr47);
         }
         §§goto(addr79);
      }
      
      private function _MultiStateMiniButtonSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.top = -7;
                     if(!_loc3_)
                     {
                        _loc1_.left = -5;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                     }
                     addr108:
                     BindingManager.executeBindings(this,"sparkle",this.sparkle);
                  }
                  §§goto(addr114);
               }
            }
            addr93:
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr98:
               this.sparkle = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr114);
            }
            §§goto(addr108);
         }
         _loc1_.id = "sparkle";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr93);
               }
               addr114:
               return _loc1_;
            }
         }
         §§goto(addr98);
      }
      
      public function ___MultiStateMiniButtonSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCurrentStateChange();
         }
      }
      
      public function ___MultiStateMiniButtonSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get iconLeft() : BriskImageDynaLib
      {
         return this._738169824iconLeft;
      }
      
      public function set iconLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._738169824iconLeft;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._738169824iconLeft = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconLeft",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconRight() : BriskImageDynaLib
      {
         return this._1402767069iconRight;
      }
      
      public function set iconRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1402767069iconRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1402767069iconRight = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconRight",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1184053038labelDisplay = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get overlayGroup() : HGroup
      {
         return this._263713807overlayGroup;
      }
      
      public function set overlayGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._263713807overlayGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr78);
         }
         this._263713807overlayGroup = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayGroup",_loc2_,param1));
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkle() : BriskImageDynaLib
      {
         return this._2011710186sparkle;
      }
      
      public function set sparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2011710186sparkle;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2011710186sparkle = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : MultistateButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

