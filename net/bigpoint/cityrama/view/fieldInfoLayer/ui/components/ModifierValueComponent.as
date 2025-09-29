package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.ModifierValueVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class ModifierValueComponent extends Group implements IStateClient2
   {
      private var _1840699177energyGroup:HGroup;
      
      private var _1464688417energyIcon:BriskImageDynaLib;
      
      private var _1836601012energyLabel:LocaLabel;
      
      private var _899936824moodGroup:HGroup;
      
      private var _306079728moodIcon:BriskImageDynaLib;
      
      private var _895838659moodLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ModifierValueVo;
      
      private var _dataIsDirty:Boolean;
      
      public function ModifierValueComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr77);
            }
         }
         this.mxmlContent = [this._ModifierValueComponent_HGroup1_c()];
         if(!_loc1_)
         {
            this.currentState = "normal";
            if(_loc1_)
            {
            }
            §§goto(addr77);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr77:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr53);
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      public function set data(param1:ModifierValueVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
               }
               addr62:
               this._dataIsDirty = true;
            }
            §§goto(addr65);
         }
         this._data = param1;
         if(!(_loc2_ && Boolean(param1)))
         {
            invalidateProperties();
            if(!(_loc2_ && Boolean(param1)))
            {
               §§goto(addr62);
            }
         }
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(_loc1_ || Boolean(this))
            {
               if(this._dataIsDirty)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     this._dataIsDirty = false;
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(this.moodLabel);
                        if(_loc1_ || Boolean(this))
                        {
                           §§push("color");
                           if(!(_loc2_ && _loc2_))
                           {
                              §§pop().setStyle(§§pop(),this.getColorFromAmount(this._data.happyValue));
                              if(!_loc2_)
                              {
                                 §§push(this.energyLabel);
                                 if(!_loc2_)
                                 {
                                    §§push("color");
                                    if(_loc1_)
                                    {
                                       §§pop().setStyle(§§pop(),this.getColorFromAmount(this._data.energyValue));
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                       addr112:
                                       §§push(this.moodIcon);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          addr211:
                                          §§push("layer_happyness_icon");
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                addr151:
                                                §§push(this._data);
                                                if(!_loc2_)
                                                {
                                                   addr155:
                                                   §§push(§§pop().happyValue);
                                                   if(_loc1_ || _loc2_)
                                                   {
                                                      §§push(0);
                                                      if(!_loc2_)
                                                      {
                                                         addr166:
                                                         if(§§pop() > §§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               §§push(this.moodLabel);
                                                               if(_loc2_ && _loc2_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(this.moodLabel);
                                                         }
                                                         §§pop().text = this._data.happyValue.toString();
                                                         if(_loc2_)
                                                         {
                                                         }
                                                      }
                                                      addr203:
                                                      if(§§pop() > §§pop())
                                                      {
                                                         if(_loc1_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(this.energyLabel);
                                                      }
                                                   }
                                                   addr202:
                                                   §§goto(addr203);
                                                   §§push(0);
                                                }
                                                §§goto(addr202);
                                                §§push(§§pop().energyValue);
                                             }
                                          }
                                          §§push(this.energyLabel);
                                          if(!_loc2_)
                                          {
                                             §§push("+");
                                             if(_loc1_ || _loc2_)
                                             {
                                             }
                                             addr235:
                                             §§pop().text = §§pop();
                                             if(_loc2_ && Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr147:
                                          §§push("layer_sad_icon");
                                       }
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc1_)
                                       {
                                          §§goto(addr151);
                                       }
                                       §§goto(addr211);
                                    }
                                    §§goto(addr235);
                                    §§push(§§pop() + this._data.energyValue.toString());
                                 }
                                 §§pop().text = this._data.energyValue.toString();
                              }
                           }
                           addr186:
                           §§pop().text = §§pop();
                           if(_loc2_)
                           {
                           }
                        }
                        §§push("+");
                        if(!_loc2_)
                        {
                           §§push(§§pop() + this._data.happyValue.toString());
                        }
                        §§goto(addr186);
                     }
                     §§push(this._data);
                     if(!_loc2_)
                     {
                        §§push(§§pop().happyValue);
                        if(_loc1_)
                        {
                           §§push(0);
                           if(!_loc2_)
                           {
                              if(§§pop() >= §§pop())
                              {
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§goto(addr112);
                                 }
                              }
                              else
                              {
                                 §§push(this.moodIcon);
                              }
                              §§goto(addr147);
                           }
                           §§goto(addr166);
                        }
                        §§goto(addr202);
                     }
                     §§goto(addr155);
                  }
               }
               §§goto(addr251);
            }
            §§goto(addr151);
            §§push(this._data);
         }
         addr251:
      }
      
      private function getColorFromAmount(param1:Number) : uint
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1);
            if(!_loc3_)
            {
               addr66:
               §§push(0);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr77);
                  }
                  §§push(param1);
               }
               if(§§pop() > §§pop())
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§push(8237580);
                     if(!_loc3_)
                     {
                        §§goto(addr77);
                     }
                  }
                  §§goto(addr79);
               }
               addr79:
               return §§pop();
               §§push(7303023);
            }
            §§goto(addr66);
            §§push(0);
         }
         §§push(14300688);
         if(!(_loc3_ && Boolean(param1)))
         {
            return §§pop();
         }
         addr77:
         return §§pop();
      }
      
      private function _ModifierValueComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._ModifierValueComponent_HGroup2_i(),this._ModifierValueComponent_HGroup3_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _ModifierValueComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 50;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr83:
                     this.moodGroup = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._ModifierValueComponent_LocaLabel1_i(),this._ModifierValueComponent_BriskImageDynaLib1_i()];
               if(!_loc2_)
               {
                  _loc1_.id = "moodGroup";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr78);
         }
         BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
         addr99:
         return _loc1_;
      }
      
      private function _ModifierValueComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.text = "+0";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr47:
            _loc1_.id = "moodLabel";
            if(!(_loc2_ && _loc2_))
            {
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  addr89:
                  BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
               }
               this.moodLabel = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr89);
               }
            }
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _ModifierValueComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_happyness_icon";
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         _loc1_.id = "moodIcon";
         if(_loc2_ || _loc2_)
         {
            addr51:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            this.moodIcon = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr83:
               BindingManager.executeBindings(this,"moodIcon",this.moodIcon);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _ModifierValueComponent_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 50;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr97);
                  }
               }
            }
            _loc1_.mxmlContent = [this._ModifierValueComponent_LocaLabel2_i(),this._ModifierValueComponent_BriskImageDynaLib2_i()];
            if(!_loc3_)
            {
               _loc1_.id = "energyGroup";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr87:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr92:
                  this.energyGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr97);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr87);
            }
            addr97:
            BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _ModifierValueComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.id = "energyLabel";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            this.energyLabel = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
         return _loc1_;
      }
      
      private function _ModifierValueComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "energy_icon";
               if(_loc3_)
               {
               }
               addr73:
               BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
               §§goto(addr79);
            }
         }
         _loc1_.id = "energyIcon";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr79:
               return _loc1_;
            }
         }
         this.energyIcon = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr73);
      }
      
      [Bindable(event="propertyChange")]
      public function get energyGroup() : HGroup
      {
         return this._1840699177energyGroup;
      }
      
      public function set energyGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1840699177energyGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1840699177energyGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyIcon() : BriskImageDynaLib
      {
         return this._1464688417energyIcon;
      }
      
      public function set energyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1464688417energyIcon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1464688417energyIcon = param1;
                  if(_loc4_ && Boolean(_loc2_))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
         addr67:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1836601012energyLabel = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._899936824moodGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodIcon() : BriskImageDynaLib
      {
         return this._306079728moodIcon;
      }
      
      public function set moodIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._306079728moodIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._306079728moodIcon = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodLabel() : LocaLabel
      {
         return this._895838659moodLabel;
      }
      
      public function set moodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._895838659moodLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
         addr63:
      }
   }
}

