package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   
   public class SpecialistSlotComponent extends Group
   {
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _76117376filledSlot:Group;
      
      private var _1844466615nameDisplay:LocaLabel;
      
      private var _1034926718profImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:IProfessionalSlotVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SpecialistSlotComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr51);
            }
         }
         this.width = 137;
         if(_loc2_ || Boolean(this))
         {
            this.mxmlContent = [this._SpecialistSlotComponent_Group2_i()];
         }
         addr51:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr38:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:IProfessionalSlotVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._data = param1 as IProfessionalSlotVo;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr60:
                  invalidateProperties();
               }
            }
            §§goto(addr62);
         }
         this._dataIsDirty = true;
         if(_loc3_)
         {
            §§goto(addr60);
         }
         addr62:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = null;
         if(_loc4_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc4_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc3_)
                  {
                  }
                  addr85:
                  this.nameDisplay.text = this._data.name;
                  if(_loc4_ || Boolean(this))
                  {
                     addr98:
                     if(this._data.profSpecialisationGfxId)
                     {
                        if(_loc4_)
                        {
                           §§push(ResourceManager.getInstance());
                           §§push("rcl.professions");
                           if(!_loc3_)
                           {
                              addr138:
                              §§push("");
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(§§pop() + §§pop());
                              }
                              §§push(§§pop().getString(§§pop(),§§pop()));
                              if(!_loc3_)
                              {
                                 §§push(§§pop());
                              }
                              _loc1_ = §§pop();
                              if(!_loc3_)
                              {
                                 §§push(this.badgeImage);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(LocaUtils);
                                    §§push("rcl.tooltips.departmentBook");
                                    if(!_loc3_)
                                    {
                                       addr170:
                                       §§push("");
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§pop().toolTip = §§pop().getString(§§pop(),§§pop() + "",[_loc1_]);
                                       if(_loc4_)
                                       {
                                          §§push(this.badgeImage);
                                          if(_loc4_)
                                          {
                                             §§pop().dynaBmpSourceName = this._data.profSpecialisationGfxId.toString();
                                             if(_loc3_ && Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                    }
                                    §§push("rcl.tooltips.departmentBook.specialization");
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr170);
                                 }
                                 addr203:
                                 §§push(this.badgeImage);
                                 if(!_loc3_)
                                 {
                                    §§push(true);
                                    if(!_loc3_)
                                    {
                                       addr258:
                                       §§push(§§pop());
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          var _loc2_:* = §§pop();
                                          if(_loc4_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§push(_loc2_);
                                                if(_loc4_ || _loc3_)
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr261:
                                                §§pop().includeInLayout = §§pop();
                                             }
                                             addr260:
                                             §§goto(addr261);
                                          }
                                          addr259:
                                          §§goto(addr260);
                                          §§push(_loc2_);
                                       }
                                       §§pop().visible = §§pop();
                                       §§goto(addr259);
                                    }
                                    addr257:
                                    _loc2_ = §§pop();
                                    §§goto(addr258);
                                 }
                                 else
                                 {
                                    addr255:
                                    §§push(false);
                                 }
                                 §§goto(addr257);
                                 §§push(§§pop());
                              }
                           }
                           §§push("rcl.professions.");
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§pop() + this._data.profSpecialisationLocaId.toString());
                           }
                           §§goto(addr138);
                        }
                     }
                     else
                     {
                        §§push(this.badgeImage);
                     }
                     addr253:
                     §§goto(addr255);
                     §§push(this.badgeImage);
                  }
                  §§push(this.badgeImage);
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§goto(addr203);
                  }
                  else
                  {
                     §§goto(addr253);
                  }
               }
            }
            this._dataIsDirty = false;
            if(_loc4_ || Boolean(_loc1_))
            {
               §§push(this.profImage);
               if(!_loc3_)
               {
                  §§push(this._data);
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(§§pop().profLib);
                     if(_loc4_ || _loc3_)
                     {
                        §§pop().dynaLibName = §§pop();
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(this.profImage);
                        }
                        §§goto(addr85);
                     }
                     addr77:
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§goto(addr85);
                     }
                  }
                  addr76:
                  §§goto(addr77);
                  §§push(§§pop().profImage);
               }
               §§goto(addr76);
               §§push(this._data);
            }
            §§goto(addr98);
         }
      }
      
      private function _SpecialistSlotComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._SpecialistSlotComponent_StickyNoteComponent1_c(),this._SpecialistSlotComponent_BriskImageDynaLib1_i(),this._SpecialistSlotComponent_BriskImageDynaLib2_i()];
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr74);
               }
            }
            _loc1_.id = "filledSlot";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr84);
         }
         this.filledSlot = _loc1_;
         if(!_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"filledSlot",this.filledSlot);
            §§goto(addr74);
         }
         addr74:
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _SpecialistSlotComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 93;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.height = 60;
               if(_loc2_)
               {
                  _loc1_.top = 100;
                  if(!_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                        _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._SpecialistSlotComponent_Array3_c);
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr79);
            }
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _SpecialistSlotComponent_Array3_c() : Array
      {
         return [this._SpecialistSlotComponent_LocaLabel1_i()];
      }
      
      private function _SpecialistSlotComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.styleName = "specialistSlotName";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.id = "nameDisplay";
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr84:
                        _loc1_.document = this;
                        if(!_loc2_)
                        {
                           addr89:
                           this.nameDisplay = _loc1_;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr94:
                  BindingManager.executeBindings(this,"nameDisplay",this.nameDisplay);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr84);
            }
            §§goto(addr94);
         }
         §§goto(addr89);
      }
      
      private function _SpecialistSlotComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "profImage";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
            }
            this.profImage = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"profImage",this.profImage);
         addr74:
         return _loc1_;
      }
      
      private function _SpecialistSlotComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "diagonal_badges";
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 0;
               if(!_loc2_)
               {
                  _loc1_.left = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr100);
               }
            }
            _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.id = "badgeImage";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr100);
               }
            }
            this.badgeImage = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
         addr100:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImage() : BriskImageDynaLib
      {
         return this._1060367224badgeImage;
      }
      
      public function set badgeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1060367224badgeImage;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1060367224badgeImage = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get filledSlot() : Group
      {
         return this._76117376filledSlot;
      }
      
      public function set filledSlot(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._76117376filledSlot;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._76117376filledSlot = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"filledSlot",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get nameDisplay() : LocaLabel
      {
         return this._1844466615nameDisplay;
      }
      
      public function set nameDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844466615nameDisplay;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameDisplay",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1844466615nameDisplay = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get profImage() : BriskImageDynaLib
      {
         return this._1034926718profImage;
      }
      
      public function set profImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1034926718profImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1034926718profImage = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"profImage",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

