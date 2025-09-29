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
   
   public class MultiStateMediumBtnSkin extends SparkSkin implements IStateClient2
   {
      private var _738169824iconLeft:BriskImageDynaLib;
      
      private var _1402767069iconRight:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _263713807overlayGroup:HGroup;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MultistateButton;
      
      public function MultiStateMediumBtnSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.cacheAsBitmap = true;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr75:
                  this.addEventListener("creationComplete",this.___MultiStateMediumBtnSkin_SparkSkin1_creationComplete);
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               this.mxmlContent = [this._MultiStateMediumBtnSkin_HGroup1_c(),this._MultiStateMediumBtnSkin_HGroup2_i(),this._MultiStateMediumBtnSkin_HGroup3_c(),this._MultiStateMediumBtnSkin_BriskImageDynaLib9_i()];
               if(_loc1_)
               {
                  this.currentState = "up";
                  if(!_loc2_)
                  {
                     this.addEventListener("currentStateChange",this.___MultiStateMediumBtnSkin_SparkSkin1_currentStateChange);
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr75);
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
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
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
         }
      }
      
      private function handleCurrentStateChange() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":1}});
            if(_loc3_)
            {
            }
            var _loc1_:§--UNKNOWN--§ = currentState;
            if(!_loc2_)
            {
               §§push("up");
               if(_loc3_)
               {
                  if(§§pop() === _loc1_)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§push(0);
                        if(!(_loc3_ || _loc3_))
                        {
                           addr215:
                        }
                     }
                     else
                     {
                        addr200:
                        §§push(2);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr215);
                        }
                     }
                  }
                  else
                  {
                     §§push("over");
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr196:
                     if(§§pop() === _loc1_)
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr200);
                        }
                     }
                     else
                     {
                        addr217:
                        if("disabled" !== _loc1_)
                        {
                           §§push(4);
                        }
                     }
                     §§push(3);
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr232);
               }
               if(§§pop() === _loc1_)
               {
                  if(_loc2_ && _loc2_)
                  {
                     §§goto(addr200);
                  }
               }
               else
               {
                  §§push("down");
                  if(!_loc2_)
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr217);
               }
               §§goto(addr232);
            }
            §§push(1);
            if(_loc2_)
            {
            }
            addr232:
            switch(§§pop())
            {
               case 0:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorUp")});
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     break;
                  }
                  addr93:
                  break;
               case 1:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorOver")});
                  if(!_loc2_)
                  {
                     break;
                  }
                  addr132:
                  TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":0}});
                  if(!_loc2_)
                  {
                     addr144:
                  }
                  break;
               case 2:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDown")});
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr93);
                  }
                  else
                  {
                     §§goto(addr132);
                  }
               case 3:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDisabled")});
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":0}});
                     if(_loc3_)
                     {
                        §§goto(addr132);
                     }
                  }
                  §§goto(addr144);
            }
            return;
            addr38:
         }
         TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":1}});
         §§goto(addr38);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc2_ || Boolean(this))
            {
               §§push(this.sparkle);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr124:
                  this.handleCurrentStateChange();
               }
               addr64:
               §§push(true);
               if(_loc2_ || _loc1_)
               {
                  §§pop().includeInLayout = §§pop();
                  if(!_loc1_)
                  {
                     §§push(this.sparkle);
                     if(_loc2_)
                     {
                        §§push(true);
                        if(_loc1_ && _loc2_)
                        {
                        }
                     }
                     else
                     {
                        addr107:
                        §§push(false);
                        if(_loc2_)
                        {
                           §§pop().includeInLayout = §§pop();
                           if(_loc2_)
                           {
                              addr113:
                              §§push(this.sparkle);
                              §§push(false);
                           }
                        }
                     }
                     §§pop().visible = §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr124);
                     }
                  }
               }
               §§pop().visible = §§pop();
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr124);
               }
               else
               {
                  §§goto(addr113);
               }
            }
            return;
         }
         if(this.hostComponent.showSparkle)
         {
            if(!_loc1_)
            {
               §§push(this.sparkle);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr124);
         }
         else
         {
            §§push(this.sparkle);
            if(_loc2_)
            {
               §§goto(addr107);
            }
         }
         §§goto(addr113);
      }
      
      private function _MultiStateMediumBtnSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr112);
               }
               _loc1_.mxmlContent = [this._MultiStateMediumBtnSkin_BriskImageDynaLib1_c(),this._MultiStateMediumBtnSkin_BriskImageDynaLib2_c(),this._MultiStateMediumBtnSkin_BriskImageDynaLib3_c()];
               addr76:
               if(_loc2_ || _loc3_)
               {
                  addr99:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr112);
               }
               §§goto(addr109);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
               addr109:
               _loc1_.document = this;
               §§goto(addr112);
            }
            §§goto(addr99);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         addr112:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "btn_left";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "btn_middle";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "btn_right";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 0;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                        _loc1_.gap = 0;
                        if(_loc2_)
                        {
                        }
                     }
                     addr77:
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.mxmlContent = [this._MultiStateMediumBtnSkin_BriskImageDynaLib4_c(),this._MultiStateMediumBtnSkin_BriskImageDynaLib5_c(),this._MultiStateMediumBtnSkin_BriskImageDynaLib6_c()];
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr146);
                     }
                     §§goto(addr125);
                  }
                  addr113:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
                  §§goto(addr135);
               }
               _loc1_.id = "overlayGroup";
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr113);
               }
               addr125:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr135:
                  this.overlayGroup = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr146);
               }
               BindingManager.executeBindings(this,"overlayGroup",this.overlayGroup);
               addr146:
               return _loc1_;
            }
            addr72:
            _loc1_.blendMode = "overlay";
            if(_loc2_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr72);
         }
         §§goto(addr77);
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "btn_left";
               if(_loc3_)
               {
               }
               §§goto(addr44);
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr41:
               _loc1_.document = this;
               §§goto(addr44);
            }
         }
         addr44:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.dynaBmpSourceName = "btn_middle";
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "btn_right";
               if(_loc3_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr77:
                  _loc1_.gap = 2;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr100);
               }
               _loc1_.mxmlContent = [this._MultiStateMediumBtnSkin_BriskImageDynaLib7_i(),this._MultiStateMediumBtnSkin_LocaLabel1_i(),this._MultiStateMediumBtnSkin_BriskImageDynaLib8_i()];
               §§goto(addr82);
            }
            _loc1_.right = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr77);
                  }
               }
               addr82:
               if(_loc3_)
               {
                  §§goto(addr100);
               }
               addr100:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               return _loc1_;
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         §§goto(addr77);
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr89);
         }
         _loc1_.id = "iconLeft";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr73:
            this.iconLeft = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr83:
               BindingManager.executeBindings(this,"iconLeft",this.iconLeft);
            }
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "multistate";
            if(!_loc2_)
            {
               _loc1_.id = "labelDisplay";
               if(_loc3_ || _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr75);
               }
            }
         }
         this.labelDisplay = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
         }
         addr75:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.includeInLayout = false;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.visible = false;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr74);
         }
         _loc1_.id = "iconRight";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr74:
            this.iconRight = _loc1_;
            if(_loc3_)
            {
               addr79:
               BindingManager.executeBindings(this,"iconRight",this.iconRight);
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _MultiStateMediumBtnSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!_loc3_)
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.top = -7;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr103:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     BindingManager.executeBindings(this,"sparkle",this.sparkle);
                  }
                  addr71:
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "sparkle";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr103);
                           }
                        }
                     }
                     §§goto(addr103);
                  }
               }
               §§goto(addr119);
            }
            this.sparkle = _loc1_;
            if(_loc2_)
            {
               §§goto(addr103);
            }
            §§goto(addr119);
         }
         _loc1_.left = -5;
         if(_loc2_)
         {
            §§goto(addr71);
         }
         addr119:
         return _loc1_;
      }
      
      public function ___MultiStateMediumBtnSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCurrentStateChange();
         }
      }
      
      public function ___MultiStateMediumBtnSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._738169824iconLeft;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._738169824iconLeft = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconLeft",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconRight() : BriskImageDynaLib
      {
         return this._1402767069iconRight;
      }
      
      public function set iconRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1402767069iconRight;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1402767069iconRight = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconRight",_loc2_,param1));
                  }
               }
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._263713807overlayGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._263713807overlayGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkle() : BriskImageDynaLib
      {
         return this._2011710186sparkle;
      }
      
      public function set sparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2011710186sparkle;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2011710186sparkle = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : MultistateButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && Boolean(param1)))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

