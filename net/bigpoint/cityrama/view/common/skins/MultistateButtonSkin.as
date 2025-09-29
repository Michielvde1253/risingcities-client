package net.bigpoint.cityrama.view.common.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.StateChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class MultistateButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _738169824iconLeft:BriskImageDynaLib;
      
      private var _1402767069iconRight:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _263713807overlayGroup:HGroup;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MultistateButton;
      
      public function MultistateButtonSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.cacheAsBitmap = true;
                  if(_loc2_ || _loc1_)
                  {
                  }
                  §§goto(addr138);
               }
            }
         }
         this.mxmlContent = [this._MultistateButtonSkin_HGroup1_c(),this._MultistateButtonSkin_HGroup2_i(),this._MultistateButtonSkin_HGroup3_c(),this._MultistateButtonSkin_BriskImageDynaLib9_i(),this._MultistateButtonSkin_BriskImageDynaLib10_i()];
         if(!_loc1_)
         {
            this.currentState = "up";
            if(_loc2_ || _loc1_)
            {
               this.addEventListener("currentStateChange",this.___MultistateButtonSkin_SparkSkin1_currentStateChange);
               if(_loc2_)
               {
               }
               §§goto(addr138);
            }
            states = [new State({
               "name":"up",
               "overrides":[]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"plusIcon",
                  "name":"dynaBmpSourceName",
                  "value":"ui_mainbar_icon_add_mouseover"
               })]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr90);
         }
         this.addEventListener("creationComplete",this.___MultistateButtonSkin_SparkSkin1_creationComplete);
         if(!_loc1_)
         {
            addr90:
            §§goto(addr138);
         }
         addr138:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr38);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               addr38:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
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
         if(_loc3_)
         {
            TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":1}});
            if(!(_loc2_ && Boolean(this)))
            {
               TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":1}});
               if(_loc3_)
               {
               }
            }
            var _loc1_:§--UNKNOWN--§ = currentState;
            if(!_loc2_)
            {
               §§push("up");
               if(_loc3_)
               {
                  if(§§pop() === _loc1_)
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr221:
                        §§push(1);
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push("over");
                     if(_loc3_)
                     {
                     }
                     addr238:
                     if(§§pop() === _loc1_)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr259:
                        if("disabled" !== _loc1_)
                        {
                           §§push(4);
                        }
                     }
                     §§push(3);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr274);
               }
               if(§§pop() === _loc1_)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr221);
                  }
               }
               else
               {
                  §§push("down");
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr238);
                  }
                  §§goto(addr259);
               }
               §§goto(addr274);
            }
            §§push(2);
            if(_loc3_ || Boolean(this))
            {
            }
            addr274:
            switch(§§pop())
            {
               case 0:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorUp")});
                  if(_loc3_ || _loc2_)
                  {
                     break;
                  }
                  addr157:
                  TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":0}});
                  if(_loc3_)
                  {
                     addr169:
                     TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":0}});
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  break;
               case 1:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorOver")});
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  break;
               case 2:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDown")});
                  if(_loc3_ || _loc3_)
                  {
                     break;
                  }
                  §§goto(addr169);
                  break;
               case 3:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDisabled")});
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr157);
                  }
            }
            return;
            addr70:
         }
         if(this.hostComponent.showPlus)
         {
            if(_loc3_ || _loc2_)
            {
               TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDisabled")});
               if(_loc2_)
               {
               }
            }
            return;
         }
         §§goto(addr70);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_ || _loc1_)
            {
               §§push(this.sparkle);
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        if(this.hostComponent.showSparkle)
                        {
                           if(_loc1_)
                           {
                           }
                           addr127:
                           §§push(this.sparkle);
                        }
                        else
                        {
                           §§push(this.sparkle);
                           if(_loc1_ || _loc1_)
                           {
                           }
                        }
                        addr130:
                        §§pop().visible = false;
                        addr129:
                        if(_loc2_)
                        {
                        }
                        §§goto(addr135);
                     }
                     addr94:
                  }
                  this.handleCurrentStateChange();
                  §§goto(addr135);
               }
               §§push(false);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().includeInLayout = §§pop();
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr127);
                  }
                  addr135:
                  return;
               }
               §§goto(addr130);
            }
            addr74:
            §§push(this.sparkle);
            if(!(_loc2_ && _loc1_))
            {
               §§push(true);
               if(!_loc2_)
               {
                  addr86:
                  §§pop().visible = §§pop();
                  if(!(_loc2_ && _loc1_))
                  {
                     §§goto(addr94);
                  }
                  else
                  {
                     §§goto(addr127);
                  }
               }
               §§goto(addr130);
            }
            §§goto(addr129);
         }
         §§push(this.sparkle);
         if(!(_loc2_ && _loc2_))
         {
            §§push(true);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().includeInLayout = §§pop();
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr74);
               }
               §§goto(addr130);
            }
            §§goto(addr86);
         }
         §§goto(addr130);
      }
      
      private function _MultistateButtonSkin_HGroup1_c() : HGroup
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
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr98);
               }
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._MultistateButtonSkin_BriskImageDynaLib1_c(),this._MultistateButtonSkin_BriskImageDynaLib2_c(),this._MultistateButtonSkin_BriskImageDynaLib3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr95);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr95:
               _loc1_.document = this;
               §§goto(addr98);
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.dynaBmpSourceName = "button_40px_left";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr47);
               }
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.dynaBmpSourceName = "button_40px_middle";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "button_40px_right";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.gap = 0;
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.verticalAlign = "middle";
                           if(_loc3_)
                           {
                           }
                           addr119:
                           BindingManager.executeBindings(this,"overlayGroup",this.overlayGroup);
                        }
                        §§goto(addr125);
                     }
                     _loc1_.blendMode = "overlay";
                     if(_loc2_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc2_)
                        {
                           _loc1_.mxmlContent = [this._MultistateButtonSkin_BriskImageDynaLib4_c(),this._MultistateButtonSkin_BriskImageDynaLib5_c(),this._MultistateButtonSkin_BriskImageDynaLib6_c()];
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr119);
                  }
               }
               _loc1_.id = "overlayGroup";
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
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr125);
         }
         this.overlayGroup = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr119);
         }
         addr125:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "button_40px_left";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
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
      
      private function _MultistateButtonSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
            _loc1_.dynaBmpSourceName = "button_40px_middle";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "button_40px_right";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr62);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.bottom = 0;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.right = 0;
                     if(!_loc3_)
                     {
                        _loc1_.gap = 10;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     addr83:
                     _loc1_.mxmlContent = [this._MultistateButtonSkin_BriskImageDynaLib7_i(),this._MultistateButtonSkin_LocaLabel1_i(),this._MultistateButtonSkin_BriskImageDynaLib8_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  addr99:
                  _loc1_.document = this;
               }
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr102);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr99);
            }
         }
         addr102:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.includeInLayout = false;
            if(!_loc3_)
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.id = "iconLeft";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr73);
            }
            addr56:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr73);
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr56);
            }
         }
         addr73:
         this.iconLeft = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            addr83:
            BindingManager.executeBindings(this,"iconLeft",this.iconLeft);
         }
         addr89:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "multistate";
            if(_loc3_)
            {
               _loc1_.id = "labelDisplay";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr59:
                  this.labelDisplay = _loc1_;
                  if(!_loc2_)
                  {
                     addr64:
                     BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
                  }
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr59);
               }
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.visible = false;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "iconRight";
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr95);
         }
         this.iconRight = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            BindingManager.executeBindings(this,"iconRight",this.iconRight);
         }
         addr95:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr119);
               }
               addr81:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr98:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr113);
               }
               §§goto(addr103);
            }
            addr61:
            _loc1_.left = -5;
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr81);
         }
         _loc1_.top = -7;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr61);
         }
         addr66:
         _loc1_.includeInLayout = false;
         if(!_loc3_)
         {
            _loc1_.id = "sparkle";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr98);
         }
         addr103:
         this.sparkle = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr113:
            BindingManager.executeBindings(this,"sparkle",this.sparkle);
            §§goto(addr119);
         }
         addr119:
         return _loc1_;
      }
      
      private function _MultistateButtonSkin_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(_loc2_)
               {
                  _loc1_.mouseEnabled = false;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.mouseChildren = false;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.right = -4;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                        addr133:
                        this.plusIcon = _loc1_;
                        if(!_loc3_)
                        {
                           addr138:
                           BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
                        }
                     }
                     _loc1_.top = -4;
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc2_)
                        {
                        }
                        addr106:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(this))
                           {
                              _loc1_.document = this;
                              if(_loc3_ && _loc2_)
                              {
                              }
                              §§goto(addr138);
                           }
                        }
                        §§goto(addr133);
                     }
                  }
                  _loc1_.visible = false;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.id = "plusIcon";
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr106);
         }
         §§goto(addr133);
      }
      
      public function ___MultistateButtonSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCurrentStateChange();
         }
      }
      
      public function ___MultistateButtonSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._738169824iconLeft = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconLeft",_loc2_,param1));
         addr63:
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
               if(_loc3_)
               {
                  this._1402767069iconRight = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconRight",_loc2_,param1));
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1184053038labelDisplay = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
               }
            }
         }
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._263713807overlayGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1849499341plusIcon;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1849499341plusIcon = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._2011710186sparkle = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._213507019hostComponent = param1;
         if(_loc3_)
         {
            §§goto(addr43);
         }
         §§goto(addr54);
      }
   }
}

