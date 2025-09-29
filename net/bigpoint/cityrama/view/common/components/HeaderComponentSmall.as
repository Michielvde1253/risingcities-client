package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class HeaderComponentSmall extends Group
   {
      private var _1065153926alignGroup:HGroup;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _label:String = "";
      
      private var _labelIsDirty:Boolean = false;
      
      public function HeaderComponentSmall()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._HeaderComponentSmall_HGroup1_c(),this._HeaderComponentSmall_HGroup2_i()];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               §§goto(addr43);
            }
            this.__moduleFactoryInitialized = true;
            addr43:
            return;
         }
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
      
      public function set label(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != this._label)
            {
               if(_loc2_ && Boolean(param1))
               {
               }
            }
            §§goto(addr51);
         }
         this._label = param1;
         if(!(_loc2_ && _loc2_))
         {
            this._labelIsDirty = true;
            if(_loc3_)
            {
               invalidateProperties();
            }
         }
         addr51:
      }
      
      public function set textHAlign(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            addr79:
            §§push(param1);
            if(_loc2_)
            {
               addr80:
               §§push("right");
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           if(_loc2_)
                           {
                              §§pop();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr89);
                           }
                           §§goto(addr75);
                        }
                     }
                     §§goto(addr72);
                  }
                  addr71:
                  addr72:
                  if(!§§pop())
                  {
                     if(!_loc3_)
                     {
                        addr75:
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(param1);
                        }
                        §§goto(addr89);
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr89);
                     }
                  }
                  addr89:
                  this.alignGroup.horizontalAlign = param1;
                  return;
                  §§push(§§pop());
               }
               §§goto(addr72);
               §§push(§§pop() == §§pop());
            }
            §§goto(addr80);
            §§push("left");
         }
         §§push(param1);
         if(!_loc3_)
         {
            §§push("center");
            if(!_loc3_)
            {
               §§push(§§pop() == §§pop());
               if(_loc2_)
               {
                  §§goto(addr71);
               }
               §§goto(addr72);
            }
            §§goto(addr80);
         }
         §§goto(addr79);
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
               if(this._labelIsDirty)
               {
                  if(_loc2_)
                  {
                     this._labelIsDirty = false;
                     if(_loc1_)
                     {
                     }
                  }
               }
            }
            this.labelDisplay.text = this._label;
         }
      }
      
      private function _HeaderComponentSmall_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._HeaderComponentSmall_BriskImageDynaLib1_c(),this._HeaderComponentSmall_BriskImageDynaLib2_c(),this._HeaderComponentSmall_BriskImageDynaLib3_c()];
                  if(!(_loc2_ && _loc2_))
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
      
      private function _HeaderComponentSmall_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr72);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_left";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 19;
            if(_loc3_)
            {
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _HeaderComponentSmall_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
               if(_loc3_ && _loc2_)
               {
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
            §§goto(addr83);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.height = 19;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         addr83:
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _HeaderComponentSmall_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_right";
         if(_loc2_ || _loc2_)
         {
            addr53:
            _loc1_.height = 19;
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
            _loc1_.document = this;
            §§goto(addr71);
         }
         addr71:
         return _loc1_;
      }
      
      private function _HeaderComponentSmall_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 19;
            if(_loc2_ || _loc3_)
            {
               _loc1_.maxHeight = 19;
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!_loc3_)
                     {
                        _loc1_.horizontalAlign = "left";
                        if(!_loc3_)
                        {
                           _loc1_.paddingLeft = 5;
                           if(_loc2_ || _loc2_)
                           {
                              _loc1_.paddingRight = 5;
                              if(_loc2_)
                              {
                                 _loc1_.mxmlContent = [this._HeaderComponentSmall_LocaLabel1_i()];
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    _loc1_.id = "alignGroup";
                                    if(_loc2_)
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
                              §§goto(addr120);
                           }
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr120);
               }
            }
         }
         BindingManager.executeBindings(this,"alignGroup",this.alignGroup);
         addr120:
         this.alignGroup = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _HeaderComponentSmall_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "emergencySuccessBarLabel";
            if(_loc2_)
            {
            }
            addr83:
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            §§goto(addr89);
         }
         _loc1_.maxDisplayedLines = 1;
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "labelDisplay";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  addr89:
                  return _loc1_;
               }
            }
            §§goto(addr83);
         }
         this.labelDisplay = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
         }
         §§goto(addr83);
      }
      
      [Bindable(event="propertyChange")]
      public function get alignGroup() : HGroup
      {
         return this._1065153926alignGroup;
      }
      
      public function set alignGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1065153926alignGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1065153926alignGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"alignGroup",_loc2_,param1));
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1184053038labelDisplay = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr48);
         }
         addr67:
      }
   }
}

