package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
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
   
   public class InfolayerMasteryRewardItemRenderer extends ItemRenderer
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var _501248986typeLabel:LocaLabel;
      
      private var _2025208835valueLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:MasteryBonusVo;
      
      private var _dirty:Boolean;
      
      public function InfolayerMasteryRewardItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._InfolayerMasteryRewardItemRenderer_HGroup1_c()];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._dirty = true;
                  if(_loc3_ || _loc3_)
                  {
                     this._data = param1 as MasteryBonusVo;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr69:
                  super.data = param1;
               }
            }
            invalidateProperties();
            if(_loc3_)
            {
               §§goto(addr69);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = null;
         if(_loc3_ || Boolean(this))
         {
            if(this._dirty)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._dirty = false;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§push(this.typeLabel);
                     §§push(LocaUtils);
                     §§push("rcl.booklayer.residential");
                     §§push("rcl.booklayer.residential.guiinfolayer.mastery.reward.label.");
                     if(_loc3_)
                     {
                        §§push(§§pop() + this._data.locaId);
                     }
                     §§pop().text = §§pop().getString(§§pop(),§§pop());
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(int(Math.ceil(this._data.value * 100)));
                        if(_loc3_)
                        {
                           _loc1_ = §§pop();
                           if(!_loc4_)
                           {
                              §§push(_loc1_);
                              if(_loc3_)
                              {
                                 §§push(0);
                                 if(_loc3_ || _loc3_)
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(_loc3_)
                                       {
                                          §§push("+ ");
                                          if(_loc3_ || Boolean(this))
                                          {
                                             _loc2_ = §§pop();
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push("- ");
                                       if(!_loc4_)
                                       {
                                          _loc2_ = §§pop();
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr191);
                                       }
                                    }
                                    addr165:
                                    _loc2_ = §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr133:
                                 if(§§pop() < §§pop())
                                 {
                                    if(_loc3_ || _loc3_)
                                    {
                                       addr176:
                                       §§push(_loc2_);
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          addr174:
                                          §§push(" ");
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc4_ && Boolean(_loc2_)))
                                             {
                                                §§goto(addr165);
                                             }
                                             addr175:
                                             §§push(§§pop());
                                          }
                                          §§goto(addr175);
                                          §§push(§§pop() + §§pop());
                                       }
                                       _loc2_ = §§pop();
                                       if(_loc3_ || Boolean(_loc1_))
                                       {
                                          §§goto(addr191);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr123);
                           }
                        }
                        addr132:
                        §§goto(addr133);
                        §§push(10);
                     }
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        §§goto(addr174);
                        §§push(_loc1_ + "%");
                     }
                     §§goto(addr176);
                  }
                  §§push(int(Math.abs(_loc1_)));
                  if(_loc3_)
                  {
                     addr123:
                     _loc1_ = §§pop();
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(_loc1_);
                     }
                     §§goto(addr191);
                  }
                  §§goto(addr132);
               }
               this.icon.dynaBmpSourceName = this._data.gfxId;
               if(_loc3_)
               {
               }
               §§goto(addr191);
            }
         }
         super.commitProperties();
         addr191:
         this.valueLabel.text = _loc2_;
         if(_loc3_)
         {
         }
      }
      
      private function _InfolayerMasteryRewardItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               addr79:
               _loc1_.document = this;
               §§goto(addr82);
            }
         }
         _loc1_.mxmlContent = [this._InfolayerMasteryRewardItemRenderer_LocaLabel1_i(),this._InfolayerMasteryRewardItemRenderer_LocaLabel2_i(),this._InfolayerMasteryRewardItemRenderer_BriskImageDynaLib1_i()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _InfolayerMasteryRewardItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.minWidth = 130;
            if(_loc2_)
            {
               _loc1_.maxWidth = 130;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr98:
               BindingManager.executeBindings(this,"typeLabel",this.typeLabel);
               §§goto(addr104);
            }
            addr83:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr93);
            }
            §§goto(addr98);
         }
         _loc1_.maxDisplayedLines = 2;
         if(!_loc3_)
         {
            _loc1_.styleName = "infoLabelLeft";
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.id = "typeLabel";
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr83);
               }
            }
            addr93:
            this.typeLabel = _loc1_;
            if(_loc3_)
            {
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _InfolayerMasteryRewardItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = null;
         _loc1_ = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 50;
            if(_loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.maxWidth = 50;
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "infoLabelRight";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "valueLabel";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr92);
            }
            §§goto(addr102);
         }
         addr87:
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr92:
            this.valueLabel = _loc1_;
            if(_loc3_ || _loc3_)
            {
               addr102:
               BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
            }
         }
         return _loc1_;
      }
      
      private function _InfolayerMasteryRewardItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.id = "icon";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr78:
                     BindingManager.executeBindings(this,"icon",this.icon);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr84);
         }
         this.icon = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr78);
         }
         addr84:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._3226745icon = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get typeLabel() : LocaLabel
      {
         return this._501248986typeLabel;
      }
      
      public function set typeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._501248986typeLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._501248986typeLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"typeLabel",_loc2_,param1));
            }
         }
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._2025208835valueLabel = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
         addr73:
      }
   }
}

