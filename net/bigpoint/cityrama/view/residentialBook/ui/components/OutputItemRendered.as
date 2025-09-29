package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.SimpleItemVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class OutputItemRendered extends ItemRenderer
   {
      private var _906050231effectAmount:LocaLabel;
      
      private var _1715632060effectName:LocaLabel;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function OutputItemRendered()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr52:
               this.percentWidth = 100;
               if(_loc1_ || _loc1_)
               {
                  this.maxWidth = 254;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
            §§goto(addr67);
         }
         this.autoDrawBackground = false;
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr52);
         }
         addr67:
         this.mxmlContent = [this._OutputItemRendered_VGroup1_c()];
         addr72:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:SimpleItemVo = null;
         if(_loc4_ || _loc3_)
         {
            if(param1 is SimpleItemVo)
            {
            }
            §§goto(addr120);
         }
         _loc2_ = param1 as SimpleItemVo;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.icon);
            if(_loc4_)
            {
               §§push(_loc2_.imageId);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§pop().dynaBmpSourceName = §§pop();
                  §§goto(addr82);
               }
               §§goto(addr72);
            }
            addr72:
            §§pop().dynaLibName = §§pop();
            if(!_loc3_)
            {
               this.effectName.text = _loc2_.text;
               if(_loc4_)
               {
               }
            }
            addr82:
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.icon);
            }
            this.effectAmount.text = LocaUtils.getThousendSeperatedNumber(Math.abs(_loc2_.amount));
            if(_loc4_ || Boolean(_loc2_))
            {
               if(_loc2_.imageTooltip != null)
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            addr120:
            return;
            §§push(_loc2_.dynaLibName);
         }
         this.toolTip = _loc2_.imageTooltip;
         §§goto(addr120);
      }
      
      private function _OutputItemRendered_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 234;
            if(_loc2_ || _loc2_)
            {
            }
            addr94:
            _loc1_.document = this;
            §§goto(addr97);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._OutputItemRendered_LocaLabel1_i(),this._OutputItemRendered_BriskImageDynaLib1_c(),this._OutputItemRendered_HGroup1_c()];
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr97:
               return _loc1_;
            }
         }
         §§goto(addr94);
      }
      
      private function _OutputItemRendered_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.left = 32;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc2_)
                  {
                     _loc1_.styleName = "residentialOutputItem";
                     if(!_loc3_)
                     {
                        _loc1_.id = "effectName";
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr78:
                     this.effectName = _loc1_;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"effectName",this.effectName);
         addr94:
         return _loc1_;
      }
      
      private function _OutputItemRendered_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopupNEW";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_list_line";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _OutputItemRendered_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalAlign = "right";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
            }
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingRight = 10;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr88);
            }
            _loc1_.gap = 3;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 28;
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr88);
               }
            }
            addr88:
            _loc1_.maxHeight = 28;
            if(_loc2_)
            {
            }
            §§goto(addr107);
         }
         _loc1_.mxmlContent = [this._OutputItemRendered_LocaLabel2_i(),this._OutputItemRendered_BriskImageDynaLib2_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr107:
                  _loc1_.document = this;
                  return _loc1_;
               }
            }
         }
         §§goto(addr88);
      }
      
      private function _OutputItemRendered_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "postitHeader";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "effectAmount";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr80);
            }
         }
         this.effectAmount = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"effectAmount",this.effectAmount);
         }
         addr80:
         return _loc1_;
      }
      
      private function _OutputItemRendered_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "icon";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr63:
            this.icon = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"icon",this.icon);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get effectAmount() : LocaLabel
      {
         return this._906050231effectAmount;
      }
      
      public function set effectAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._906050231effectAmount;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr72);
         }
         this._906050231effectAmount = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectAmount",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectName() : LocaLabel
      {
         return this._1715632060effectName;
      }
      
      public function set effectName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1715632060effectName;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1715632060effectName = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectName",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3226745icon = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

