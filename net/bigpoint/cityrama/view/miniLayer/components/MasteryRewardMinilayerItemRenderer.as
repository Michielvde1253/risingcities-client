package net.bigpoint.cityrama.view.miniLayer.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class MasteryRewardMinilayerItemRenderer extends ItemRenderer
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var _501248986typeLabel:LocaLabel;
      
      private var _2025208835valueLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:MasteryBonusVo;
      
      private var _dirty:Boolean;
      
      public function MasteryRewardMinilayerItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr87);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc1_)
         {
            this.height = 20;
            if(!(_loc2_ && Boolean(this)))
            {
               this.width = 340;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.maxWidth = 340;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr87);
         }
         this.mxmlContent = [this._MasteryRewardMinilayerItemRenderer_HGroup1_c()];
         addr87:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr41);
         }
         addr41:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc2_ || Boolean(this))
               {
                  this._dirty = true;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr76);
            }
            §§goto(addr69);
         }
         this._data = param1 as MasteryBonusVo;
         if(!(_loc3_ && _loc3_))
         {
            addr69:
            invalidateProperties();
            if(_loc2_)
            {
               super.data = param1;
            }
            §§goto(addr76);
         }
         addr76:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = 0;
         var _loc2_:* = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this._dirty)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr221);
         }
         this._dirty = false;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(this.typeLabel);
            §§push(LocaUtils);
            §§push("rcl.booklayer.residential");
            §§push("rcl.booklayer.residential.guiinfolayer.mastery.reward.label.");
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.locaId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§push(int(Math.ceil(this._data.value * 100)));
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_ = §§pop();
                  if(_loc4_)
                  {
                     §§push(_loc1_);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           if(§§pop() >= §§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§push("+ ");
                                 if(!_loc3_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc3_)
                                    {
                                    }
                                    addr208:
                                    this.icon.dynaBmpSourceName = this._data.gfxId;
                                    if(_loc3_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr221);
                                 }
                                 else
                                 {
                                    addr130:
                                    _loc2_ = §§pop();
                                    if(_loc4_ || _loc3_)
                                    {
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§push("- ");
                              if(_loc4_ || _loc3_)
                              {
                                 §§goto(addr130);
                              }
                           }
                           addr181:
                           _loc2_ = §§pop();
                           if(_loc4_)
                           {
                              §§goto(addr192);
                           }
                           §§goto(addr208);
                        }
                        §§goto(addr159);
                     }
                  }
               }
               addr149:
               _loc1_ = §§pop();
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  addr158:
                  addr159:
                  if(§§pop() < §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc4_)
                        {
                           §§push(" ");
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!(_loc3_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr181);
                              }
                           }
                           §§goto(addr191);
                        }
                        addr192:
                        §§goto(addr184);
                     }
                  }
                  addr184:
                  §§push(_loc2_);
                  if(!_loc3_)
                  {
                     addr191:
                     §§push(§§pop() + (_loc1_ + "%"));
                  }
                  _loc2_ = §§pop();
                  if(_loc3_)
                  {
                  }
                  addr221:
                  super.commitProperties();
                  return;
                  §§push(_loc1_);
                  §§push(10);
               }
            }
            this.valueLabel.text = _loc2_;
            if(_loc4_)
            {
               §§goto(addr208);
            }
            §§goto(addr221);
         }
         §§push(int(Math.abs(_loc1_)));
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr149);
         }
         §§goto(addr158);
      }
      
      private function _MasteryRewardMinilayerItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._MasteryRewardMinilayerItemRenderer_LocaLabel1_i(),this._MasteryRewardMinilayerItemRenderer_LocaLabel2_i(),this._MasteryRewardMinilayerItemRenderer_BriskImageDynaLib1_i()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _MasteryRewardMinilayerItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.maxWidth = 230;
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc2_)
                  {
                  }
                  addr94:
                  BindingManager.executeBindings(this,"typeLabel",this.typeLabel);
               }
            }
            §§goto(addr100);
         }
         _loc1_.styleName = "infoLabelLeft";
         if(!_loc3_)
         {
            _loc1_.setStyle("fontSize",14);
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "typeLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
               }
            }
            this.typeLabel = _loc1_;
            if(_loc2_)
            {
               §§goto(addr94);
            }
         }
         addr100:
         return _loc1_;
      }
      
      private function _MasteryRewardMinilayerItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 50;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.maxWidth = 50;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "infoLabelRight";
               if(!(_loc2_ && _loc3_))
               {
                  addr72:
                  _loc1_.setStyle("fontSize",14);
                  if(_loc3_)
                  {
                     addr78:
                     _loc1_.id = "valueLabel";
                     if(!_loc2_)
                     {
                        addr83:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        this.valueLabel = _loc1_;
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr116);
                     }
                  }
                  BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
                  addr116:
                  return _loc1_;
               }
               §§goto(addr78);
            }
         }
         §§goto(addr83);
      }
      
      private function _MasteryRewardMinilayerItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc2_)
            {
               _loc1_.id = "icon";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr85);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         this.icon = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"icon",this.icon);
         }
         addr85:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3226745icon = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get typeLabel() : LocaLabel
      {
         return this._501248986typeLabel;
      }
      
      public function set typeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._501248986typeLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._501248986typeLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"typeLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get valueLabel() : LocaLabel
      {
         return this._2025208835valueLabel;
      }
      
      public function set valueLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2025208835valueLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2025208835valueLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
               }
            }
         }
      }
   }
}

