package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class SideSpecialistSlotComponent extends Group
   {
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _1420004117emptySlot:Group;
      
      private var _76117376filledSlot:Group;
      
      private var _1844466615nameDisplay:LocaLabel;
      
      private var _3387378note:StickyNoteComponent;
      
      private var _1034926718profImage:BriskImageDynaLib;
      
      private var _1042337429requiredLabel:LocaLabel;
      
      private var _339532710serviceImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalSlotVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SideSpecialistSlotComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 137;
                  if(_loc2_)
                  {
                     this.mxmlContent = [this._SideSpecialistSlotComponent_Group2_i(),this._SideSpecialistSlotComponent_Group3_i()];
                  }
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:ProfessionalSlotVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
                  this._data = param1 as ProfessionalSlotVo;
                  if(_loc2_ || Boolean(this))
                  {
                     this._dataIsDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  addr73:
                  validateNow();
               }
            }
            §§goto(addr75);
         }
         invalidateProperties();
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr73);
         }
         addr75:
      }
      
      public function get professionalId() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._data);
            if(_loc2_)
            {
               §§goto(addr50);
            }
            §§goto(addr36);
         }
         addr36:
         §§push(§§pop().professionalId);
         if(!(_loc1_ && _loc1_))
         {
            §§push(§§pop());
            if(_loc1_)
            {
            }
         }
         addr50:
         if(§§pop() == null)
         {
            §§push(0);
         }
         this._data;
         return §§pop();
      }
      
      public function enableNameDisplay(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.nameDisplay);
            if(!(_loc2_ && _loc3_))
            {
               §§push(param1);
               if(_loc3_ || param1)
               {
                  §§pop().visible = §§pop();
                  §§goto(addr75);
               }
               §§goto(addr58);
            }
            addr58:
            §§pop().includeInLayout = §§pop();
            if(_loc2_)
            {
            }
            addr75:
            if(_loc3_)
            {
               §§push(this.nameDisplay);
            }
            return;
            §§push(param1);
         }
         §§push(this.note);
         if(_loc3_)
         {
            §§push(param1);
            if(!_loc2_)
            {
               §§pop().visible = §§pop();
               if(!_loc2_)
               {
                  §§push(this.note);
               }
               §§goto(addr75);
            }
            addr74:
            §§pop().includeInLayout = §§pop();
            §§goto(addr75);
         }
         §§goto(addr74);
         §§push(param1);
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            super.commitProperties();
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(this._dataIsDirty);
               if(_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(this))
                     {
                        this._dataIsDirty = false;
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           this.emptySlot.visible = this.emptySlot.includeInLayout = this._data.empty;
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              this.filledSlot.visible = this.filledSlot.includeInLayout = !this._data.empty;
                              if(_loc5_)
                              {
                              }
                           }
                           addr107:
                           this.serviceImage.dynaBmpSourceName = this._data.reqSpecialisationGfxId.toString();
                           if(_loc5_)
                           {
                           }
                           §§push(this._data.reqDepartment);
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              loop0:
                              while(true)
                              {
                                 var _loc4_:* = §§pop();
                                 if(!(_loc6_ && Boolean(_loc1_)))
                                 {
                                    §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                    if(!(_loc6_ && Boolean(this)))
                                    {
                                       §§push(_loc4_);
                                       if(_loc5_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc6_ && Boolean(_loc2_)))
                                             {
                                                §§push(0);
                                                if(_loc6_ && Boolean(this))
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.HOSPITAL);
                                             if(_loc5_)
                                             {
                                                §§push(_loc4_);
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc5_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                                   }
                                                   addr307:
                                                   §§push(2);
                                                   if(_loc5_ || Boolean(_loc3_))
                                                   {
                                                      addr315:
                                                   }
                                                }
                                             }
                                          }
                                          addr320:
                                          switch(§§pop())
                                          {
                                             case 0:
                                                §§push(ResourceManager.getInstance());
                                                if(_loc5_)
                                                {
                                                   §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.requiredGradeNameFirefighting")));
                                                   if(_loc5_)
                                                   {
                                                      §§push(§§pop());
                                                      if(!(_loc6_ && Boolean(_loc3_)))
                                                      {
                                                         _loc2_ = §§pop();
                                                         if(!_loc6_)
                                                         {
                                                            break;
                                                         }
                                                         addr222:
                                                         break;
                                                      }
                                                      addr357:
                                                      §§push(§§pop().replace("{1}",this._data.reqSpecialisationrank.toString()));
                                                      if(_loc6_)
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr180:
                                                      §§push(§§pop());
                                                      if(!(_loc6_ && Boolean(_loc2_)))
                                                      {
                                                         _loc2_ = §§pop();
                                                         if(_loc5_)
                                                         {
                                                            break;
                                                         }
                                                         addr482:
                                                         §§push(this.badgeImage);
                                                      }
                                                      else
                                                      {
                                                         addr211:
                                                         §§push(§§pop());
                                                         if(_loc5_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!(_loc6_ && Boolean(_loc1_)))
                                                            {
                                                               §§goto(addr222);
                                                            }
                                                            break;
                                                         }
                                                      }
                                                      addr484:
                                                      §§push(StringUtil);
                                                      §§push(ResourceManager.getInstance());
                                                      §§push("rcl.tooltips.departmentBook");
                                                      if(!_loc6_)
                                                      {
                                                         addr497:
                                                         §§push("");
                                                         if(_loc5_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                         }
                                                         §§pop().toolTip = §§pop().substitute(§§pop().getString(§§pop(),§§pop() + ""),_loc3_);
                                                         break loop0;
                                                      }
                                                      §§push("rcl.tooltips.departmentBook.specialization");
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr497);
                                                   }
                                                   _loc1_ = §§pop();
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      this.requiredLabel.text = _loc1_;
                                                      if(_loc5_ || Boolean(_loc3_))
                                                      {
                                                         break loop0;
                                                      }
                                                      addr404:
                                                      addr409:
                                                      addr408:
                                                      addr406:
                                                      this.profImage.dynaBmpSourceName = this._data.profImage;
                                                      if(_loc5_)
                                                      {
                                                         addr412:
                                                         this.nameDisplay.text = this._data.name;
                                                         if(_loc6_ && Boolean(_loc3_))
                                                         {
                                                         }
                                                         break loop0;
                                                      }
                                                      addr441:
                                                      §§push(ResourceManager.getInstance());
                                                   }
                                                   §§push(this.badgeImage);
                                                   if(_loc5_)
                                                   {
                                                      §§pop().dynaBmpSourceName = this._data.profSpecialisationGfxId.toString();
                                                      if(_loc5_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr441);
                                                      }
                                                      §§goto(addr482);
                                                   }
                                                   §§goto(addr484);
                                                }
                                                addr443:
                                                §§push("rcl.professions");
                                                if(_loc5_ || Boolean(_loc3_))
                                                {
                                                   addr463:
                                                   §§push("");
                                                   if(!(_loc6_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§push(§§pop().getString(§§pop(),§§pop() + this._data.profSpecialisationLocaId.toString()));
                                                   if(!_loc6_)
                                                   {
                                                      addr471:
                                                      §§push(§§pop());
                                                   }
                                                }
                                                §§push("rcl.professions.");
                                                if(_loc5_)
                                                {
                                                }
                                                §§goto(addr463);
                                             case 1:
                                                §§push(ResourceManager.getInstance());
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.requiredGradeNameMedical")));
                                                   if(!(_loc6_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr180);
                                                   }
                                                   §§goto(addr471);
                                                }
                                                else
                                                {
                                                   addr202:
                                                   §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.requiredGradeNameCrime")));
                                                   if(_loc6_)
                                                   {
                                                      continue;
                                                   }
                                                }
                                                §§goto(addr211);
                                             case 2:
                                                §§push(ResourceManager.getInstance());
                                                if(!(_loc6_ && Boolean(_loc1_)))
                                                {
                                                   §§goto(addr202);
                                                }
                                                §§goto(addr443);
                                          }
                                          §§push(_loc1_);
                                          if(_loc5_ || Boolean(_loc3_))
                                          {
                                             §§push("{0}");
                                             if(!_loc6_)
                                             {
                                                §§push(§§pop().replace(§§pop(),_loc2_));
                                                if(!_loc6_)
                                                {
                                                   _loc1_ = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      §§push(_loc1_);
                                                      if(_loc5_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      §§goto(addr471);
                                                   }
                                                   §§goto(addr482);
                                                }
                                             }
                                          }
                                          §§goto(addr357);
                                       }
                                       addr306:
                                       if(§§pop() === §§pop())
                                       {
                                          §§goto(addr307);
                                       }
                                       else
                                       {
                                          §§push(3);
                                       }
                                       §§goto(addr320);
                                    }
                                    §§goto(addr306);
                                    §§push(_loc4_);
                                 }
                                 §§push(1);
                                 if(_loc6_)
                                 {
                                    §§goto(addr315);
                                 }
                                 §§goto(addr320);
                              }
                           }
                           _loc3_ = §§pop();
                           if(!_loc6_)
                           {
                              §§goto(addr482);
                           }
                           addr129:
                        }
                     }
                     §§push(this._data.empty);
                  }
                  return;
               }
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(_loc1_)))
                  {
                     §§goto(addr107);
                  }
               }
               else
               {
                  §§push(this.profImage);
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     §§push(this._data);
                     if(!_loc6_)
                     {
                        §§push(§§pop().profLib);
                        if(_loc5_)
                        {
                           §§pop().dynaLibName = §§pop();
                           if(_loc5_)
                           {
                              §§goto(addr404);
                           }
                           §§goto(addr412);
                        }
                        §§goto(addr409);
                     }
                     §§goto(addr408);
                  }
               }
               §§goto(addr406);
            }
         }
         §§push(ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.requiredGrade")));
         if(_loc5_)
         {
            §§push(§§pop());
         }
         _loc1_ = §§pop();
         §§goto(addr129);
      }
      
      private function _SideSpecialistSlotComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._SideSpecialistSlotComponent_VGroup1_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "emptySlot";
                     if(_loc2_)
                     {
                     }
                  }
                  addr64:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr81);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr81);
         }
         BindingManager.executeBindings(this,"emptySlot",this.emptySlot);
         addr81:
         this.emptySlot = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.gap = -5;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr85);
               }
            }
         }
         _loc1_.mxmlContent = [this._SideSpecialistSlotComponent_StickyNoteComponent1_c()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr85);
               }
            }
         }
         addr85:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.tapeTop = true;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.height = 140;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._SideSpecialistSlotComponent_Array4_c);
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  addr82:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr82);
               }
            }
         }
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_Array4_c() : Array
      {
         return [this._SideSpecialistSlotComponent_VGroup2_c()];
      }
      
      private function _SideSpecialistSlotComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr62:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr67:
                        _loc1_.document = this;
                     }
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            _loc1_.mxmlContent = [this._SideSpecialistSlotComponent_BriskImageDynaLib1_i(),this._SideSpecialistSlotComponent_LocaLabel1_i()];
            if(_loc2_)
            {
               §§goto(addr62);
            }
            §§goto(addr67);
         }
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "big_badges";
            if(_loc3_)
            {
            }
            addr63:
            this.serviceImage = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"serviceImage",this.serviceImage);
            }
            §§goto(addr79);
         }
         _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
         if(!_loc3_)
         {
            _loc1_.id = "serviceImage";
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr73);
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _SideSpecialistSlotComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr79:
            this.requiredLabel = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr89:
               BindingManager.executeBindings(this,"requiredLabel",this.requiredLabel);
            }
            §§goto(addr95);
         }
         _loc1_.maxDisplayedLines = 3;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "requiredSpecialistSlot";
            if(_loc3_)
            {
               _loc1_.text = "DEV: Required Firefighter level 3";
               if(_loc3_)
               {
                  _loc1_.id = "requiredLabel";
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr79);
      }
      
      private function _SideSpecialistSlotComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._SideSpecialistSlotComponent_StickyNoteComponent2_i(),this._SideSpecialistSlotComponent_Group4_c()];
                  if(!_loc3_)
                  {
                     _loc1_.id = "filledSlot";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr93);
            }
            this.filledSlot = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr93);
         }
         BindingManager.executeBindings(this,"filledSlot",this.filledSlot);
         addr93:
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_StickyNoteComponent2_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 93;
            if(!_loc2_)
            {
               _loc1_.height = 60;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 100;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!_loc2_)
                     {
                        _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._SideSpecialistSlotComponent_Array7_c);
                        if(!_loc2_)
                        {
                           _loc1_.id = "note";
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr82:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr82);
                     }
                  }
               }
               this.note = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"note",this.note);
         }
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_Array7_c() : Array
      {
         return [this._SideSpecialistSlotComponent_LocaLabel2_i()];
      }
      
      private function _SideSpecialistSlotComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.styleName = "specialistSlotName";
                     if(_loc3_)
                     {
                        _loc1_.id = "nameDisplay";
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     addr89:
                     this.nameDisplay = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"nameDisplay",this.nameDisplay);
            }
            §§goto(addr105);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr105:
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 121;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 120;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr92);
               }
               §§goto(addr82);
            }
         }
         _loc1_.mxmlContent = [this._SideSpecialistSlotComponent_BriskImageDynaLib2_i(),this._SideSpecialistSlotComponent_BriskImageDynaLib3_i()];
         if(!(_loc3_ && _loc3_))
         {
            addr82:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr92);
               }
            }
            §§goto(addr92);
         }
         addr92:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc3_)
               {
               }
               addr47:
               _loc1_.id = "profImage";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr74);
         }
         _loc1_.dynaBmpSourceName = "polaroid_friend";
         if(_loc3_)
         {
            §§goto(addr47);
         }
         addr74:
         this.profImage = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"profImage",this.profImage);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _SideSpecialistSlotComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "diagonal_badges";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(!_loc2_)
               {
                  _loc1_.left = -20;
                  if(!_loc2_)
                  {
                     _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                     if(_loc2_)
                     {
                     }
                  }
                  addr62:
                  _loc1_.id = "badgeImage";
                  if(!(_loc2_ && _loc2_))
                  {
                     addr72:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     addr99:
                     this.badgeImage = _loc1_;
                     if(_loc3_)
                     {
                        addr104:
                        BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
                     }
                  }
               }
               return _loc1_;
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr99);
            }
            §§goto(addr104);
         }
         _loc1_.dynaBmpSourceName = "";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr62);
         }
         §§goto(addr72);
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
               if(_loc4_)
               {
               }
               addr44:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._1060367224badgeImage = param1;
         if(!_loc3_)
         {
            §§goto(addr44);
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get emptySlot() : Group
      {
         return this._1420004117emptySlot;
      }
      
      public function set emptySlot(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1420004117emptySlot;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emptySlot",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1420004117emptySlot = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"filledSlot",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._76117376filledSlot = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get nameDisplay() : LocaLabel
      {
         return this._1844466615nameDisplay;
      }
      
      public function set nameDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1844466615nameDisplay;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameDisplay",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1844466615nameDisplay = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get note() : StickyNoteComponent
      {
         return this._3387378note;
      }
      
      public function set note(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3387378note;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._3387378note = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"note",_loc2_,param1));
         addr73:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1034926718profImage = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"profImage",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get requiredLabel() : LocaLabel
      {
         return this._1042337429requiredLabel;
      }
      
      public function set requiredLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1042337429requiredLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1042337429requiredLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"requiredLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get serviceImage() : BriskImageDynaLib
      {
         return this._339532710serviceImage;
      }
      
      public function set serviceImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._339532710serviceImage;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._339532710serviceImage = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"serviceImage",_loc2_,param1));
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
   }
}

