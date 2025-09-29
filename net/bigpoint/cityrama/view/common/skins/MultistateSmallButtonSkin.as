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
   
   public class MultistateSmallButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _738169824iconLeft:BriskImageDynaLib;
      
      private var _1402767069iconRight:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _263713807overlayGroup:HGroup;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MultistateButton;
      
      public function MultistateSmallButtonSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.cacheAsBitmap = true;
                  if(_loc2_)
                  {
                  }
                  addr80:
                  this.addEventListener("creationComplete",this.___MultistateSmallButtonSkin_SparkSkin1_creationComplete);
                  if(!_loc2_)
                  {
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
               addr73:
               this.addEventListener("currentStateChange",this.___MultistateSmallButtonSkin_SparkSkin1_currentStateChange);
               if(_loc1_)
               {
                  §§goto(addr80);
               }
            }
            this.mxmlContent = [this._MultistateSmallButtonSkin_HGroup1_c(),this._MultistateSmallButtonSkin_HGroup2_i(),this._MultistateSmallButtonSkin_HGroup3_c(),this._MultistateSmallButtonSkin_BriskImageDynaLib9_i()];
            if(_loc1_)
            {
               this.currentState = "up";
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr80);
            }
            §§goto(addr73);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr48);
            }
            this.__moduleFactoryInitialized = true;
            addr48:
            return;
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":1}});
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            var _loc1_:§--UNKNOWN--§ = currentState;
            if(_loc2_ || _loc3_)
            {
               §§push("up");
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop() === _loc1_)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                           addr234:
                        }
                     }
                  }
                  else
                  {
                     §§push("over");
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr236:
                     if(§§pop() === _loc1_)
                     {
                        addr238:
                        §§push(3);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           addr246:
                        }
                     }
                     else
                     {
                        §§push(4);
                     }
                  }
                  §§goto(addr251);
               }
               if(§§pop() === _loc1_)
               {
                  if(_loc3_ && _loc3_)
                  {
                     addr219:
                     §§push(2);
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr234);
                     }
                     else
                     {
                        §§goto(addr246);
                     }
                  }
               }
               else
               {
                  §§push("down");
                  if(_loc2_)
                  {
                     if(§§pop() === _loc1_)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           §§goto(addr219);
                        }
                     }
                     else
                     {
                        §§push("disabled");
                     }
                     §§goto(addr238);
                  }
                  §§goto(addr236);
               }
               §§goto(addr251);
            }
            §§push(1);
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr251:
            switch(§§pop())
            {
               case 0:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorUp")});
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     break;
                  }
                  TweenMax.to(this.iconLeft,0,{"colorMatrixFilter":{"saturation":0}});
                  addr112:
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr136:
                     TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":0}});
                     if(_loc2_)
                     {
                     }
                  }
                  break;
               case 1:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorOver")});
                  if(_loc3_)
                  {
                  }
                  break;
               case 2:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDown")});
                  if(!_loc3_)
                  {
                     break;
                  }
                  §§goto(addr136);
                  break;
               case 3:
                  TweenMax.to(this.overlayGroup,0,{"tint":this.hostComponent.getStyle("colorDisabled")});
                  if(_loc3_)
                  {
                  }
                  §§goto(addr112);
            }
            return;
            addr47:
         }
         TweenMax.to(this.iconRight,0,{"colorMatrixFilter":{"saturation":1}});
         §§goto(addr47);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this.sparkle);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(!_loc1_)
                     {
                        if(this.hostComponent.showSparkle)
                        {
                           if(_loc2_)
                           {
                              §§push(this.sparkle);
                              if(_loc2_)
                              {
                                 §§push(true);
                                 if(!_loc1_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr131);
                                 }
                                 addr110:
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc2_ || _loc2_)
                                 {
                                    addr118:
                                    §§push(this.sparkle);
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(this.sparkle);
                           if(_loc2_ || _loc1_)
                           {
                              addr95:
                              §§push(false);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§goto(addr110);
                              }
                              §§pop().visible = §§pop();
                              if(_loc2_ || Boolean(this))
                              {
                              }
                              §§goto(addr131);
                           }
                        }
                     }
                     §§push(this.sparkle);
                     if(_loc2_ || _loc1_)
                     {
                        §§push(true);
                        if(_loc2_)
                        {
                           §§pop().visible = §§pop();
                           if(!(_loc2_ || _loc1_))
                           {
                              §§goto(addr118);
                           }
                           §§goto(addr131);
                        }
                        else
                        {
                           §§goto(addr110);
                        }
                     }
                     else
                     {
                        §§goto(addr95);
                     }
                     §§goto(addr95);
                  }
               }
               §§goto(addr95);
               §§push(false);
            }
         }
         this.handleCurrentStateChange();
         addr131:
      }
      
      private function _MultistateSmallButtonSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ && Boolean(this))
               {
               }
               addr67:
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr100);
               }
               _loc1_.mxmlContent = [this._MultistateSmallButtonSkin_BriskImageDynaLib1_c(),this._MultistateSmallButtonSkin_BriskImageDynaLib2_c(),this._MultistateSmallButtonSkin_BriskImageDynaLib3_c()];
               if(_loc3_)
               {
                  §§goto(addr100);
               }
               §§goto(addr105);
            }
            addr52:
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr62);
            }
            §§goto(addr67);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr52);
         }
         addr62:
         _loc1_.gap = 0;
         if(_loc3_)
         {
            §§goto(addr67);
         }
         addr100:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr105:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "button_31px_left";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr50);
               }
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.dynaBmpSourceName = "button_31px_middle";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr62);
               }
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "button_31px_right";
               if(_loc3_)
               {
               }
               §§goto(addr50);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr86:
                  _loc1_.mxmlContent = [this._MultistateSmallButtonSkin_BriskImageDynaLib4_c(),this._MultistateSmallButtonSkin_BriskImageDynaLib5_c(),this._MultistateSmallButtonSkin_BriskImageDynaLib6_c()];
                  if(!_loc3_)
                  {
                     addr97:
                     _loc1_.id = "overlayGroup";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr139:
                     BindingManager.executeBindings(this,"overlayGroup",this.overlayGroup);
                     §§goto(addr145);
                  }
                  addr112:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr129);
                  }
                  §§goto(addr139);
               }
               §§goto(addr107);
            }
            §§goto(addr81);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.blendMode = "overlay";
                  if(_loc2_)
                  {
                     addr81:
                     _loc1_.horizontalAlign = "center";
                     if(!_loc3_)
                     {
                        §§goto(addr86);
                     }
                     §§goto(addr107);
                  }
                  §§goto(addr86);
               }
               addr107:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr112);
                  }
               }
               addr129:
               this.overlayGroup = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr145:
               return _loc1_;
            }
            §§goto(addr139);
         }
         §§goto(addr97);
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr50);
         }
         _loc1_.dynaBmpSourceName = "button_31px_left";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.dynaBmpSourceName = "button_31px_middle";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "button_31px_right";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr59);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr59);
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                     _loc1_.right = 0;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.gap = 10;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr112);
            }
            §§goto(addr76);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && _loc3_))
         {
            addr76:
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._MultistateSmallButtonSkin_BriskImageDynaLib7_i(),this._MultistateSmallButtonSkin_LocaLabel1_i(),this._MultistateSmallButtonSkin_BriskImageDynaLib8_i()];
               if(_loc2_)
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
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.visible = false;
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "iconLeft";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr64:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr69:
                  this.iconLeft = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr80);
               }
               BindingManager.executeBindings(this,"iconLeft",this.iconLeft);
               addr80:
               return _loc1_;
            }
         }
         §§goto(addr69);
      }
      
      private function _MultistateSmallButtonSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "multistate";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "labelDisplay";
               if(_loc3_)
               {
               }
               addr64:
               this.labelDisplay = _loc1_;
               if(!(_loc2_ && _loc3_))
               {
                  addr74:
                  BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
               }
               §§goto(addr80);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr80:
               return _loc1_;
            }
            §§goto(addr74);
         }
         §§goto(addr64);
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr71:
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               addr88:
               this.iconRight = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  addr98:
                  BindingManager.executeBindings(this,"iconRight",this.iconRight);
               }
            }
            §§goto(addr104);
         }
         _loc1_.visible = false;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "iconRight";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr104:
                  return _loc1_;
               }
               §§goto(addr88);
            }
            §§goto(addr98);
         }
         §§goto(addr71);
      }
      
      private function _MultistateSmallButtonSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.visible = false;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.top = -7;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.left = -5;
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.includeInLayout = false;
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr109);
         }
         _loc1_.id = "sparkle";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr109);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr109:
            this.sparkle = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr119:
               BindingManager.executeBindings(this,"sparkle",this.sparkle);
            }
            return _loc1_;
         }
         §§goto(addr119);
      }
      
      public function ___MultistateSmallButtonSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCurrentStateChange();
         }
      }
      
      public function ___MultistateSmallButtonSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._738169824iconLeft = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconLeft",_loc2_,param1));
         addr72:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1402767069iconRight = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconRight",_loc2_,param1));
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_ || _loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._263713807overlayGroup = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayGroup",_loc2_,param1));
         addr68:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2011710186sparkle = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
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
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

