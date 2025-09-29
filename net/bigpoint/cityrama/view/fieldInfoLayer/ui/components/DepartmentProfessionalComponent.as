package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.DepartmentProfessionalComponentVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class DepartmentProfessionalComponent extends Group
   {
      private var _109532659slot1:DepartmentProfessionalSlotCheckComponent;
      
      private var _109532660slot2:DepartmentProfessionalSlotCheckComponent;
      
      private var _109532661slot3:DepartmentProfessionalSlotCheckComponent;
      
      private var _109532662slot4:DepartmentProfessionalSlotCheckComponent;
      
      private var _109532663slot5:DepartmentProfessionalSlotCheckComponent;
      
      private var _109532664slot6:DepartmentProfessionalSlotCheckComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:Vector.<DepartmentProfessionalComponentVo>;
      
      private var _isDirty:Boolean;
      
      private var _slotVector:Vector.<DepartmentProfessionalSlotCheckComponent>;
      
      public function DepartmentProfessionalComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         this.mxmlContent = [this._DepartmentProfessionalComponent_VGroup1_c()];
         addr63:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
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
      
      public function set data(param1:Vector.<DepartmentProfessionalComponentVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || Boolean(this))
               {
                  this._data = param1;
                  if(!_loc3_)
                  {
                     this._isDirty = true;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr64);
         }
         invalidateProperties();
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:int = 0;
         if(!(_loc4_ && _loc2_))
         {
            super.commitProperties();
            addr109:
            if(!(_loc4_ && _loc3_))
            {
               §§push(this._data);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§pop();
                           if(!(_loc4_ && _loc2_))
                           {
                              §§push(this._isDirty);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(§§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr89);
                              }
                           }
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr89);
               }
               §§pop();
               if(_loc3_)
               {
                  addr89:
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr115:
                     _loc1_ = 0;
                     while(_loc1_ < this._data.length)
                     {
                        §§push(Boolean(this._data[_loc1_]));
                        if(!(_loc4_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                           addr148:
                           if(§§pop())
                           {
                              if(_loc3_ || _loc3_)
                              {
                                 this.slotVector[_loc1_].data = this._data[_loc1_];
                                 if(_loc4_)
                                 {
                                    continue;
                                 }
                                 this.slotVector[_loc1_].includeInLayout = this.slotVector[_loc1_].visible = true;
                                 if(_loc4_)
                                 {
                                    continue;
                                 }
                              }
                              break;
                           }
                           _loc1_++;
                           if(!(_loc3_ || Boolean(this)))
                           {
                              break;
                           }
                           continue;
                        }
                        §§pop();
                        if(_loc4_ && _loc3_)
                        {
                           continue;
                        }
                        §§goto(addr148);
                        §§push(Boolean(this.slotVector[_loc1_]));
                     }
                  }
                  return;
                  §§push(Boolean(this.slotVector));
               }
            }
            if(this._data.length)
            {
               if(_loc3_)
               {
               }
               §§goto(addr115);
            }
            §§goto(addr89);
         }
         this._isDirty = false;
         if(!_loc4_)
         {
            §§goto(addr109);
         }
         §§goto(addr115);
      }
      
      private function get slotVector() : Vector.<DepartmentProfessionalSlotCheckComponent>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(!this._slotVector)
            {
               if(_loc2_)
               {
                  this._slotVector = new Vector.<DepartmentProfessionalSlotCheckComponent>();
                  if(_loc2_)
                  {
                  }
               }
               this._slotVector.push(this.slot1,this.slot2,this.slot3,this.slot4,this.slot5,this.slot6);
            }
         }
         return this._slotVector;
      }
      
      private function _DepartmentProfessionalComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
               }
               addr83:
               _loc1_.document = this;
            }
            §§goto(addr86);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._DepartmentProfessionalComponent_HGroup1_c(),this._DepartmentProfessionalComponent_HGroup2_c()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr83);
         }
         addr86:
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 15;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent1_i(),this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent2_i(),this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent3_i()];
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent1_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(!_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.visible = false;
               if(!_loc3_)
               {
                  _loc1_.id = "slot1";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr73:
               this.slot1 = _loc1_;
               if(!_loc3_)
               {
                  BindingManager.executeBindings(this,"slot1",this.slot1);
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr73);
         }
         addr84:
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent2_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.visible = false;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "slot2";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr79);
         }
         addr79:
         this.slot2 = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            BindingManager.executeBindings(this,"slot2",this.slot2);
         }
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent3_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
            _loc1_.id = "slot3";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         BindingManager.executeBindings(this,"slot3",this.slot3);
         addr83:
         this.slot3 = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 15;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent4_i(),this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent5_i(),this._DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent6_i()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent4_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || _loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
               }
               addr64:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr69);
         }
         _loc1_.id = "slot4";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            addr69:
            this.slot4 = _loc1_;
            if(!_loc2_)
            {
               addr74:
               BindingManager.executeBindings(this,"slot4",this.slot4);
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent5_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.includeInLayout = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
               }
               addr52:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"slot5",this.slot5);
                  }
               }
               this.slot5 = _loc1_;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr84);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "slot5";
         if(_loc3_)
         {
         }
         §§goto(addr52);
      }
      
      private function _DepartmentProfessionalComponent_DepartmentProfessionalSlotCheckComponent6_i() : DepartmentProfessionalSlotCheckComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DepartmentProfessionalSlotCheckComponent = new DepartmentProfessionalSlotCheckComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc2_ && _loc2_)
               {
               }
               addr84:
               BindingManager.executeBindings(this,"slot6",this.slot6);
               §§goto(addr90);
            }
         }
         _loc1_.id = "slot6";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr90:
                  return _loc1_;
               }
            }
         }
         this.slot6 = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr84);
      }
      
      [Bindable(event="propertyChange")]
      public function get slot1() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532659slot1;
      }
      
      public function set slot1(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532659slot1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._109532659slot1 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot1",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get slot2() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532660slot2;
      }
      
      public function set slot2(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532660slot2;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._109532660slot2 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot2",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot3() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532661slot3;
      }
      
      public function set slot3(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532661slot3;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._109532661slot3 = param1;
                  if(_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot3",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot4() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532662slot4;
      }
      
      public function set slot4(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532662slot4;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._109532662slot4 = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot4",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot5() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532663slot5;
      }
      
      public function set slot5(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532663slot5;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._109532663slot5 = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot5",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get slot6() : DepartmentProfessionalSlotCheckComponent
      {
         return this._109532664slot6;
      }
      
      public function set slot6(param1:DepartmentProfessionalSlotCheckComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532664slot6;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._109532664slot6 = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot6",_loc2_,param1));
         addr67:
      }
   }
}

