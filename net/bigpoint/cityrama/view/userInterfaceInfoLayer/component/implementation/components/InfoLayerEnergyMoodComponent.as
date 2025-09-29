package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.InfoLayerConfigPlayfieldItemVo;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class InfoLayerEnergyMoodComponent extends Group
   {
      private var _1840699177energyGroup:HGroup;
      
      private var _1836601012energyLabel:LocaLabel;
      
      private var _899936824moodGroup:HGroup;
      
      private var _895838659moodLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:InfoLayerConfigPlayfieldItemVo;
      
      private var _dataDirty:Boolean;
      
      public function InfoLayerEnergyMoodComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ && Boolean(this))
               {
               }
            }
            this.percentWidth = 100;
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr68);
         }
         this.mxmlContent = [this._InfoLayerEnergyMoodComponent_VGroup1_c()];
         addr68:
      }
      
      private static function getColorFromAmount(param1:Number) : uint
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1);
            if(!(_loc3_ && InfoLayerEnergyMoodComponent))
            {
               addr66:
               §§push(0);
               if(!_loc3_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        §§push(14300688);
                        if(!(_loc3_ && _loc3_))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr79);
                  }
                  §§push(param1);
               }
               if(§§pop() > §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(8237580);
                     if(_loc2_ || InfoLayerEnergyMoodComponent)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr79);
               }
            }
            §§goto(addr66);
            §§push(0);
         }
         addr79:
         7303023;
         return §§pop();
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
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         addr40:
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
      
      public function set data(param1:InfoLayerConfigPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._data = param1;
            if(_loc3_)
            {
               this._dataDirty = true;
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         if(!_loc5_)
         {
            super.commitProperties();
            if(!_loc5_)
            {
               if(this._dataDirty)
               {
                  if(!_loc5_)
                  {
                     this._dataDirty = false;
                     if(!_loc5_)
                     {
                        §§push(this._data);
                        if(!_loc5_)
                        {
                           addr57:
                           §§push(§§pop().moodValue);
                           if(_loc4_)
                           {
                              §§push(§§pop());
                              if(!_loc5_)
                              {
                                 _loc1_ = §§pop();
                                 if(_loc4_)
                                 {
                                 }
                                 addr148:
                                 §§push(this.moodLabel);
                                 if(_loc4_)
                                 {
                                    §§pop().text = _loc1_.toString();
                                    if(_loc4_)
                                    {
                                       addr157:
                                       §§push(this.energyLabel);
                                       if(!(_loc5_ && _loc3_))
                                       {
                                          §§pop().text = _loc2_.toString();
                                          if(_loc4_ || Boolean(this))
                                          {
                                          }
                                          addr197:
                                          §§push(this.energyLabel);
                                       }
                                       §§pop().setStyle("color",getColorFromAmount(_loc2_));
                                    }
                                 }
                                 §§pop().setStyle("color",getColorFromAmount(_loc1_));
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§goto(addr197);
                                 }
                              }
                              addr56:
                              §§push(§§pop());
                           }
                           _loc2_ = §§pop();
                           if(_loc4_)
                           {
                              §§push(this);
                              §§push(this);
                              if(!_loc5_)
                              {
                                 §§push(!isNaN(_loc2_));
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                    if(!(_loc5_ && Boolean(_loc1_)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc5_ && Boolean(this)))
                                          {
                                             §§pop();
                                          }
                                       }
                                    }
                                    addr99:
                                    var _loc3_:* = §§pop();
                                    §§pop().includeInLayout = §§pop();
                                    §§pop().visible = _loc3_;
                                    if(!(_loc5_ && Boolean(_loc1_)))
                                    {
                                       this.moodGroup.includeInLayout = _loc3_ = !isNaN(_loc1_);
                                       this.moodGroup.visible = _loc3_;
                                       if(!_loc5_)
                                       {
                                          this.energyGroup.includeInLayout = _loc3_ = !isNaN(_loc2_);
                                          this.energyGroup.visible = _loc3_;
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§goto(addr148);
                                          }
                                       }
                                    }
                                 }
                                 addr91:
                                 §§goto(addr99);
                                 §§push(§§pop());
                              }
                              §§goto(addr91);
                              §§push(!isNaN(_loc1_));
                           }
                           §§goto(addr157);
                        }
                        addr48:
                        §§push(§§pop().energyValue);
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§goto(addr56);
                        }
                        §§goto(addr57);
                     }
                  }
               }
               return;
            }
            §§goto(addr48);
            §§push(this._data);
         }
         §§goto(addr148);
         §§push(this.moodLabel);
      }
      
      private function _InfoLayerEnergyMoodComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._InfoLayerEnergyMoodComponent_HGroup1_c()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerEnergyMoodComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._InfoLayerEnergyMoodComponent_HGroup2_i(),this._InfoLayerEnergyMoodComponent_HGroup3_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr58);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerEnergyMoodComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  addr93:
                  this.moodGroup = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     addr103:
                     BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
                  }
               }
               _loc1_.mxmlContent = [this._InfoLayerEnergyMoodComponent_LocaLabel1_i(),this._InfoLayerEnergyMoodComponent_BriskImageDynaLib1_c()];
               if(!_loc2_)
               {
                  _loc1_.id = "moodGroup";
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr103);
               }
               §§goto(addr93);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr93);
         }
         §§goto(addr103);
      }
      
      private function _InfoLayerEnergyMoodComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.styleName = "infoLabelRight";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "moodLabel";
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            this.moodLabel = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
         addr89:
         return _loc1_;
      }
      
      private function _InfoLayerEnergyMoodComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_happyness_icon";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerEnergyMoodComponent_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  addr92:
                  BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
               }
               §§goto(addr98);
            }
            _loc1_.mxmlContent = [this._InfoLayerEnergyMoodComponent_LocaLabel2_i(),this._InfoLayerEnergyMoodComponent_BriskImageDynaLib2_c()];
            if(!_loc3_)
            {
               _loc1_.id = "energyGroup";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr87);
            }
            §§goto(addr92);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            addr87:
            this.energyGroup = _loc1_;
            if(_loc3_)
            {
            }
            addr98:
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _InfoLayerEnergyMoodComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.styleName = "infoLabelRight";
               if(!_loc3_)
               {
                  _loc1_.id = "energyLabel";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr68:
            this.energyLabel = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
            }
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _InfoLayerEnergyMoodComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "shopenergy";
               if(_loc3_)
               {
               }
               §§goto(addr49);
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr46:
               _loc1_.document = this;
               §§goto(addr49);
            }
         }
         addr49:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get energyGroup() : HGroup
      {
         return this._1840699177energyGroup;
      }
      
      public function set energyGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1840699177energyGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1840699177energyGroup = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyLabel() : LocaLabel
      {
         return this._1836601012energyLabel;
      }
      
      public function set energyLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1836601012energyLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1836601012energyLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodGroup() : HGroup
      {
         return this._899936824moodGroup;
      }
      
      public function set moodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._899936824moodGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._899936824moodGroup = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get moodLabel() : LocaLabel
      {
         return this._895838659moodLabel;
      }
      
      public function set moodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._895838659moodLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

