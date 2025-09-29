package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class DebossedBackgroundComponent extends Group
   {
      private var _1682792238bottomLeft:BriskImageDynaLib;
      
      private var _2071581600bottomMiddle:BriskImageDynaLib;
      
      private var _621290831bottomRight:BriskImageDynaLib;
      
      private var _818275524middleLeft:BriskImageDynaLib;
      
      private var _351511670middleMiddle:BriskImageDynaLib;
      
      private var _408923527middleRight:BriskImageDynaLib;
      
      private var _1140120836topLeft:BriskImageDynaLib;
      
      private var _407211190topMiddle:BriskImageDynaLib;
      
      private var _978346553topRight:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function DebossedBackgroundComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               addr63:
               this.mxmlContent = [this._DebossedBackgroundComponent_VGroup1_c()];
            }
            §§goto(addr68);
         }
         this.percentWidth = 100;
         if(!(_loc1_ && Boolean(this)))
         {
            this.percentHeight = 100;
            if(!_loc1_)
            {
               §§goto(addr63);
            }
         }
         addr68:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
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
               §§goto(addr53);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      private function _DebossedBackgroundComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._DebossedBackgroundComponent_HGroup1_c(),this._DebossedBackgroundComponent_HGroup2_c(),this._DebossedBackgroundComponent_HGroup3_c()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr93);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.gap = 0;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._DebossedBackgroundComponent_BriskImageDynaLib1_i(),this._DebossedBackgroundComponent_BriskImageDynaLib2_i(),this._DebossedBackgroundComponent_BriskImageDynaLib3_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr70);
                  }
               }
            }
         }
         addr70:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_left_top";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr73:
               this.topLeft = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  addr83:
                  BindingManager.executeBindings(this,"topLeft",this.topLeft);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "topLeft";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr83);
               }
            }
         }
         §§goto(addr73);
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr52);
         }
         _loc1_.dynaBmpSourceName = "debossed_bg_top";
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               addr52:
               _loc1_.id = "topMiddle";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr90);
                  }
                  §§goto(addr79);
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr79:
                  this.topMiddle = _loc1_;
                  if(_loc3_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"topMiddle",this.topMiddle);
                  }
                  §§goto(addr90);
               }
               addr90:
               return _loc1_;
            }
            §§goto(addr84);
         }
         §§goto(addr79);
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_right_top";
               if(_loc2_)
               {
                  _loc1_.id = "topRight";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr63:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr68:
                     this.topRight = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr79);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
               §§goto(addr79);
            }
            §§goto(addr68);
         }
         BindingManager.executeBindings(this,"topRight",this.topRight);
         addr79:
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            _loc1_.mxmlContent = [this._DebossedBackgroundComponent_BriskImageDynaLib4_i(),this._DebossedBackgroundComponent_BriskImageDynaLib5_i(),this._DebossedBackgroundComponent_BriskImageDynaLib6_i()];
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr61:
               if(!_loc3_)
               {
                  addr79:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        addr89:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_left";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "middleLeft";
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        addr94:
                        this.middleLeft = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr94);
               }
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"middleLeft",this.middleLeft);
         addr105:
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.dynaBmpSourceName = "debossed_bg_center";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.id = "middleMiddle";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr98);
                     }
                     addr88:
                     this.middleMiddle = _loc1_;
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr98);
                     }
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr88);
         }
         addr98:
         BindingManager.executeBindings(this,"middleMiddle",this.middleMiddle);
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_right";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.id = "middleRight";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr74:
                     this.middleRight = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"middleRight",this.middleRight);
         addr90:
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._DebossedBackgroundComponent_BriskImageDynaLib7_i(),this._DebossedBackgroundComponent_BriskImageDynaLib8_i(),this._DebossedBackgroundComponent_BriskImageDynaLib9_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_left_bottom";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "bottomLeft";
                  if(_loc2_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr78:
                     this.bottomLeft = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"bottomLeft",this.bottomLeft);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "debossed_bg_bottom";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr99:
                  BindingManager.executeBindings(this,"bottomMiddle",this.bottomMiddle);
               }
               _loc1_.id = "bottomMiddle";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr99);
                  }
                  addr94:
                  this.bottomMiddle = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr99);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr94);
         }
         §§goto(addr99);
      }
      
      private function _DebossedBackgroundComponent_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_ || _loc3_)
            {
            }
            addr84:
            BindingManager.executeBindings(this,"bottomRight",this.bottomRight);
            §§goto(addr90);
         }
         _loc1_.dynaBmpSourceName = "debossed_bg_right_bottom";
         if(!_loc2_)
         {
            _loc1_.id = "bottomRight";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr90:
                  return _loc1_;
               }
            }
            _loc1_.document = this;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr84);
         }
         this.bottomRight = _loc1_;
         if(_loc3_ || Boolean(this))
         {
         }
         §§goto(addr84);
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomLeft() : BriskImageDynaLib
      {
         return this._1682792238bottomLeft;
      }
      
      public function set bottomLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1682792238bottomLeft;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1682792238bottomLeft = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomLeft",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomMiddle() : BriskImageDynaLib
      {
         return this._2071581600bottomMiddle;
      }
      
      public function set bottomMiddle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2071581600bottomMiddle;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2071581600bottomMiddle = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomMiddle",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomRight() : BriskImageDynaLib
      {
         return this._621290831bottomRight;
      }
      
      public function set bottomRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._621290831bottomRight;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._621290831bottomRight = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomRight",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get middleLeft() : BriskImageDynaLib
      {
         return this._818275524middleLeft;
      }
      
      public function set middleLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._818275524middleLeft;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._818275524middleLeft = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleLeft",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get middleMiddle() : BriskImageDynaLib
      {
         return this._351511670middleMiddle;
      }
      
      public function set middleMiddle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._351511670middleMiddle;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._351511670middleMiddle = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleMiddle",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get middleRight() : BriskImageDynaLib
      {
         return this._408923527middleRight;
      }
      
      public function set middleRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._408923527middleRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._408923527middleRight = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleRight",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get topLeft() : BriskImageDynaLib
      {
         return this._1140120836topLeft;
      }
      
      public function set topLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1140120836topLeft;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         this._1140120836topLeft = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topLeft",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get topMiddle() : BriskImageDynaLib
      {
         return this._407211190topMiddle;
      }
      
      public function set topMiddle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._407211190topMiddle;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._407211190topMiddle = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topMiddle",_loc2_,param1));
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get topRight() : BriskImageDynaLib
      {
         return this._978346553topRight;
      }
      
      public function set topRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._978346553topRight;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topRight",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._978346553topRight = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
   }
}

