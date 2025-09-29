package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.ImprovementIconComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class ImprovementIconComponent extends Group
   {
      private var _949820541flavourLabel:LocaLabel;
      
      private var _100029144icon1:ImprovementIcon;
      
      private var _100029145icon2:ImprovementIcon;
      
      private var _100029146icon3:ImprovementIcon;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementIconComponentVo;
      
      private var _dirty:Boolean;
      
      public function ImprovementIconComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr65:
               this.addEventListener("creationComplete",this.___ImprovementIconComponent_Group1_creationComplete);
               §§goto(addr70);
            }
            this.percentWidth = 100;
            if(_loc1_ && _loc1_)
            {
            }
            addr70:
            return;
         }
         this.mxmlContent = [this._ImprovementIconComponent_VGroup1_c()];
         if(_loc2_ || _loc1_)
         {
         }
         §§goto(addr65);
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
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.flavourLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.improvement.slotDescription");
         }
      }
      
      public function set data(param1:ImprovementIconComponentVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._dirty = true;
            if(_loc3_)
            {
               this._data = param1;
               if(_loc4_)
               {
               }
            }
            §§goto(addr50);
         }
         this.includeInLayout = this.visible = this._data.enabled;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr50);
         }
         addr50:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._dirty);
            if(_loc1_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop();
                        addr92:
                        if(_loc1_)
                        {
                           §§push(Boolean(this._data));
                        }
                        this.icon2.currentState = this._data.getIcon2;
                        if(_loc1_)
                        {
                           this.icon3.currentState = this._data.getIcon3;
                           if(_loc1_ || Boolean(this))
                           {
                              addr113:
                              super.commitProperties();
                           }
                        }
                        §§goto(addr115);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc1_))
               {
                  this._dirty = false;
                  if(_loc1_ || _loc2_)
                  {
                  }
                  addr115:
                  return;
               }
               §§goto(addr92);
            }
            §§goto(addr113);
         }
         this.icon1.currentState = this._data.getIcon1;
         if(_loc1_ || Boolean(this))
         {
         }
         §§goto(addr92);
      }
      
      private function _ImprovementIconComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.paddingLeft = 16;
                  if(_loc2_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
               §§goto(addr81);
            }
         }
         _loc1_.paddingRight = 14;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementIconComponent_HGroup1_c(),this._ImprovementIconComponent_VGroup2_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr78);
                  }
               }
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ImprovementIconComponent_LocaLabel1_i(),this._ImprovementIconComponent_HGroup2_c()];
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr60);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr60);
         }
         _loc1_.document = this;
         addr60:
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.height = 24;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.styleName = "residentialOutputItem";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.setStyle("verticalAlign","middle");
                        if(_loc2_)
                        {
                           _loc1_.id = "flavourLabel";
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr104);
                  }
                  addr94:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr94);
            }
         }
         addr99:
         this.flavourLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._ImprovementIconComponent_ImprovementIcon1_i(),this._ImprovementIconComponent_ImprovementIcon2_i(),this._ImprovementIconComponent_ImprovementIcon3_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr68);
               }
            }
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_ImprovementIcon1_i() : ImprovementIcon
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementIcon = new ImprovementIcon();
         if(_loc2_)
         {
            _loc1_.id = "icon1";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr58);
                  }
               }
            }
         }
         this.icon1 = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr58);
         }
         addr58:
         BindingManager.executeBindings(this,"icon1",this.icon1);
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_ImprovementIcon2_i() : ImprovementIcon
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementIcon = new ImprovementIcon();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "icon2";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.icon2 = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"icon2",this.icon2);
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_ImprovementIcon3_i() : ImprovementIcon
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementIcon = new ImprovementIcon();
         if(_loc3_)
         {
            _loc1_.id = "icon3";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr65);
               }
            }
            §§goto(addr59);
         }
         this.icon3 = _loc1_;
         if(_loc3_)
         {
            addr59:
            BindingManager.executeBindings(this,"icon3",this.icon3);
            §§goto(addr65);
         }
         addr65:
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ImprovementIconComponent_BriskImageDynaLib1_c(),this._ImprovementIconComponent_Group2_c()];
                     if(_loc2_)
                     {
                     }
                     addr73:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _ImprovementIconComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr63:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  addr73:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ImprovementIconComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 2;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      public function ___ImprovementIconComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._949820541flavourLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._949820541flavourLabel = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon1() : ImprovementIcon
      {
         return this._100029144icon1;
      }
      
      public function set icon1(param1:ImprovementIcon) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100029144icon1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon1",_loc2_,param1));
            }
            §§goto(addr51);
         }
         this._100029144icon1 = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr43);
               }
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon2() : ImprovementIcon
      {
         return this._100029145icon2;
      }
      
      public function set icon2(param1:ImprovementIcon) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100029145icon2;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._100029145icon2 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon2",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon3() : ImprovementIcon
      {
         return this._100029146icon3;
      }
      
      public function set icon3(param1:ImprovementIcon) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100029146icon3;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon3",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._100029146icon3 = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
      }
   }
}

