package net.bigpoint.cityrama.view.productionBook.ui.components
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr73);
         }
         mx_internal::_document = this;
         if(!_loc1_)
         {
            this.autoDrawBackground = false;
            if(_loc2_ || _loc2_)
            {
               this.percentWidth = 100;
               if(!_loc1_)
               {
                  this.maxWidth = 230;
                  if(!(_loc1_ && _loc1_))
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         addr73:
         this.mxmlContent = [this._OutputItemRendered_VGroup1_c()];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
            this.__moduleFactoryInitialized = true;
            addr44:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:SimpleItemVo = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         if(!_loc5_)
         {
            if(param1 is SimpleItemVo)
            {
            }
            §§goto(addr160);
         }
         _loc2_ = param1 as SimpleItemVo;
         if(_loc6_ || Boolean(_loc2_))
         {
            §§push(this.icon);
            if(_loc6_ || Boolean(this))
            {
               §§push(_loc2_.imageId);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!_loc5_)
                  {
                     §§push(this.icon);
                  }
                  §§goto(addr160);
               }
               §§goto(addr66);
            }
            addr66:
            §§pop().dynaLibName = §§pop();
            if(!_loc5_)
            {
               this.effectName.text = _loc2_.text;
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§push(LocaUtils.getThousendSeperatedNumber(Math.abs(_loc2_.maxAmount)));
                  if(_loc6_)
                  {
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        _loc3_ = §§pop();
                        if(_loc6_)
                        {
                        }
                     }
                  }
                  addr115:
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     addr118:
                     _loc4_ = §§pop();
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§push(this.effectAmount);
                        §§push(_loc4_ + "/");
                        if(_loc6_)
                        {
                           §§push(§§pop() + _loc3_);
                        }
                        §§pop().text = §§pop();
                        if(_loc6_)
                        {
                           §§push(_loc2_.imageTooltip);
                        }
                     }
                     §§goto(addr160);
                  }
                  if(§§pop() != null)
                  {
                     if(_loc5_ && Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr160);
               }
            }
            this.toolTip = _loc2_.imageTooltip;
            addr160:
            return;
            §§push(_loc2_.dynaLibName);
         }
         §§push(LocaUtils.getThousendSeperatedNumber(Math.abs(_loc2_.amount)));
         if(_loc6_ || Boolean(param1))
         {
            §§goto(addr115);
         }
         §§goto(addr118);
      }
      
      private function _OutputItemRendered_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr75);
            }
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._OutputItemRendered_LocaLabel1_i(),this._OutputItemRendered_BriskImageDynaLib1_c(),this._OutputItemRendered_HGroup1_c()];
               if(_loc3_)
               {
                  addr75:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _OutputItemRendered_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.left = 32;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr76:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr93:
                     this.effectName = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
                  BindingManager.executeBindings(this,"effectName",this.effectName);
                  §§goto(addr109);
               }
            }
            _loc1_.styleName = "residentialOutputItem";
            if(_loc2_ || _loc3_)
            {
            }
            addr109:
            return _loc1_;
         }
         _loc1_.id = "effectName";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr76);
               }
            }
            §§goto(addr93);
         }
         §§goto(addr76);
      }
      
      private function _OutputItemRendered_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopupNEW";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_list_line";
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
         }
         return _loc1_;
      }
      
      private function _OutputItemRendered_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalAlign = "right";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.paddingRight = 10;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.gap = 3;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr93:
                  _loc1_.mxmlContent = [this._OutputItemRendered_LocaLabel2_i(),this._OutputItemRendered_BriskImageDynaLib2_i()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr115);
               }
               _loc1_.height = 28;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr112);
         }
         _loc1_.maxHeight = 28;
         if(!_loc3_)
         {
            §§goto(addr93);
         }
         addr112:
         _loc1_.document = this;
         addr115:
         return _loc1_;
      }
      
      private function _OutputItemRendered_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "postitHeader";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "effectAmount";
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            addr79:
            BindingManager.executeBindings(this,"effectAmount",this.effectAmount);
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
         }
         this.effectAmount = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr79);
         }
         addr85:
         return _loc1_;
      }
      
      private function _OutputItemRendered_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.id = "icon";
               if(_loc3_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            this.icon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"icon",this.icon);
         addr79:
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._906050231effectAmount = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectAmount",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get effectName() : LocaLabel
      {
         return this._1715632060effectName;
      }
      
      public function set effectName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1715632060effectName;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1715632060effectName = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectName",_loc2_,param1));
            }
         }
         addr62:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._3226745icon = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
            }
         }
         addr68:
      }
   }
}

