package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class HeaderComponent extends Group
   {
      private var _1977189542headerIcon:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _label:String;
      
      private var _labelInvalid:Boolean = false;
      
      private var _iconInvalid:Boolean = false;
      
      private var _iconData:BriskDynaVo;
      
      public function HeaderComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr52);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.mxmlContent = [this._HeaderComponent_Rect1_c(),this._HeaderComponent_HGroup1_c()];
         }
         addr52:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            return;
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
      
      public function get label() : String
      {
         return this._label;
      }
      
      public function set maxDisplayedLines(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.labelDisplay.maxDisplayedLines = param1;
         }
      }
      
      public function set labelSidePaddings(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.labelDisplay);
            if(_loc2_)
            {
               §§push("paddingLeft");
               if(_loc2_)
               {
                  §§push(param1);
                  if(_loc2_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     if(_loc2_)
                     {
                        §§push(this.labelDisplay);
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                        addr51:
                        §§pop().invalidateProperties();
                     }
                     §§goto(addr52);
                  }
                  §§goto(addr46);
               }
               addr45:
               addr46:
               §§pop().setStyle(§§pop(),§§pop());
               if(_loc2_)
               {
               }
               addr52:
               return;
               §§push(param1);
            }
            §§goto(addr45);
            §§push("paddingRight");
         }
         §§goto(addr51);
         §§push(this.labelDisplay);
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._label = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               this._labelInvalid = true;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr49);
            }
         }
         invalidateProperties();
         addr49:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!_loc3_)
            {
               §§push(this._labelInvalid);
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop());
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              §§pop();
                              if(_loc2_)
                              {
                              }
                              addr175:
                              this.headerIcon.briskDynaVo = this._iconData;
                              addr178:
                              return;
                              addr173:
                           }
                           addr106:
                           §§push(§§pop());
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop();
                           if(!(_loc3_ && _loc1_))
                           {
                              addr157:
                              §§push(this.headerIcon);
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                              }
                              §§pop().includeInLayout = this.headerIcon.visible = true;
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr173);
                              }
                              §§goto(addr178);
                           }
                           addr146:
                           §§push(this.headerIcon);
                           if(!_loc3_)
                           {
                              §§goto(addr157);
                           }
                           §§goto(addr175);
                        }
                     }
                     addr128:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           addr136:
                           this._iconInvalid = false;
                           if(_loc2_ || _loc1_)
                           {
                              §§goto(addr146);
                           }
                        }
                     }
                     §§goto(addr175);
                  }
                  addr98:
                  §§push(§§pop());
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr106);
                  }
                  §§goto(addr128);
               }
               addr67:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     this._labelInvalid = false;
                     if(!(_loc3_ && _loc2_))
                     {
                        addr89:
                        this.labelDisplay.text = this._label;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr136);
                     }
                     §§goto(addr157);
                  }
                  §§goto(addr146);
               }
            }
            §§push(this.labelDisplay);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop());
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr67);
               }
               §§goto(addr128);
            }
            §§goto(addr89);
         }
         §§push(this._iconInvalid);
         if(!_loc3_)
         {
            §§goto(addr98);
         }
         §§goto(addr106);
      }
      
      public function set icon(param1:BriskDynaVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._iconInvalid = true;
            if(!_loc3_)
            {
               this._iconData = param1;
               if(_loc3_ && Boolean(param1))
               {
               }
               §§goto(addr39);
            }
         }
         invalidateProperties();
         addr39:
      }
      
      private function _HeaderComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 2;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 2;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr170:
               _loc1_.filters = [this._HeaderComponent_DropShadowFilter1_c()];
               if(_loc3_)
               {
                  addr177:
                  _loc1_.initialized(this,null);
               }
            }
            _loc1_.bottom = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.bottomLeftRadiusX = 10;
               if(!_loc2_)
               {
                  _loc1_.bottomLeftRadiusY = 30;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.bottomRightRadiusX = 10;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr107:
                     _loc1_.topLeftRadiusX = 10;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.topLeftRadiusY = 30;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           _loc1_.topRightRadiusX = 10;
                           if(!_loc2_)
                           {
                              _loc1_.topRightRadiusY = 30;
                              if(_loc2_)
                              {
                              }
                              addr147:
                              _loc1_.minHeight = 24;
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                        }
                        _loc1_.percentHeight = 100;
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr147);
                        }
                     }
                     §§goto(addr177);
                  }
                  _loc1_.fill = this._HeaderComponent_RadialGradient1_c();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr177);
               }
               §§goto(addr170);
            }
            _loc1_.bottomRightRadiusY = 30;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr107);
            }
            §§goto(addr177);
         }
         return _loc1_;
      }
      
      private function _HeaderComponent_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!_loc2_)
         {
            _loc1_.entries = [this._HeaderComponent_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _HeaderComponent_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.color = 165328;
            if(_loc2_)
            {
               _loc1_.ratio = 0.5;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.alpha = 0.45;
         addr49:
         return _loc1_;
      }
      
      private function _HeaderComponent_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!_loc2_)
         {
            _loc1_.distance = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.blurX = 3;
               if(_loc3_)
               {
                  _loc1_.blurY = 3;
                  if(_loc3_)
                  {
                     _loc1_.color = 165328;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.alpha = 0.45;
         }
         return _loc1_;
      }
      
      private function _HeaderComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
               }
               addr56:
               _loc1_.paddingTop = 3;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.paddingBottom = 3;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._HeaderComponent_Group2_c(),this._HeaderComponent_LocaLabel1_i()];
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr102:
                     _loc1_.document = this;
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr102);
                  }
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr102);
         }
         return _loc1_;
      }
      
      private function _HeaderComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._HeaderComponent_BriskImageDynaLib1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _HeaderComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr105);
            }
            addr99:
            BindingManager.executeBindings(this,"headerIcon",this.headerIcon);
            §§goto(addr105);
         }
         _loc1_.top = -8;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "headerIcon";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               this.headerIcon = _loc1_;
               if(_loc3_)
               {
               }
            }
            addr105:
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      private function _HeaderComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.styleName = "StatusBarStyle";
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr84:
            this.labelDisplay = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.id = "labelDisplay";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
               return _loc1_;
            }
         }
         §§goto(addr84);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerIcon() : BriskImageDynaLib
      {
         return this._1977189542headerIcon;
      }
      
      public function set headerIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1977189542headerIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1977189542headerIcon = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerIcon",_loc2_,param1));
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
   }
}

