package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.departmentBook.vo.ProfessionalDepartmentSlotVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class DepartmentSlotItemrenderer extends ItemRenderer implements IStateClient2
   {
      public static const SLOT_CLICKED:String = "SLOT_CLICKED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         SLOT_CLICKED = "SLOT_CLICKED";
      }
      
      private var _1422826205attentionImage:BriskImageDynaLib;
      
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _795017652clickLabel:LocaLabel;
      
      private var _1420004117emptySlot:Group;
      
      private var _116713604expireImage:BriskImageDynaLib;
      
      private var _76117376filledSlot:Group;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _1844466615nameDisplay:LocaLabel;
      
      private var _1211656884nameGroup:Group;
      
      private var _1034926718profImage:BriskImageDynaLib;
      
      private var _339532710serviceImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalDepartmentSlotVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function DepartmentSlotItemrenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.autoDrawBackground = false;
                  if(_loc1_)
                  {
                     this.width = 137;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr136);
            }
            this.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               this.mxmlContent = [this._DepartmentSlotItemrenderer_Group1_i(),this._DepartmentSlotItemrenderer_Group3_i(),this._DepartmentSlotItemrenderer_BriskImageDynaLib9_i()];
               if(_loc1_ || Boolean(this))
               {
                  this.currentState = "normal";
                  if(_loc1_)
                  {
                     this.addEventListener("creationComplete",this.___DepartmentSlotItemrenderer_ItemRenderer1_creationComplete);
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr136);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"infoIcon",
                  "name":"dynaBmpSourceName",
                  "value":"architect_icon_detailinfo_mouseover"
               })]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr95);
         }
         this.addEventListener("click",this.___DepartmentSlotItemrenderer_ItemRenderer1_click);
         if(_loc1_)
         {
            addr95:
            §§goto(addr136);
         }
         addr136:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":13475921,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
         }
      }
      
      override public function set currentState(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.currentState = param1;
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.data = param1;
            if(_loc3_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc2_)
                  {
                  }
                  addr50:
                  this._dataIsDirty = true;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr62);
            }
            invalidateProperties();
            §§goto(addr62);
         }
         this._data = param1 as ProfessionalDepartmentSlotVo;
         if(!_loc2_)
         {
            §§goto(addr50);
         }
         addr62:
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            super.commitProperties();
            if(_loc4_)
            {
               §§push(this._dataIsDirty);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  if(§§pop())
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        this._dataIsDirty = false;
                        if(_loc4_)
                        {
                           §§push(this.clickLabel);
                           §§push(ResourceManager.getInstance());
                           §§push("rcl.booklayer.departmentBook");
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              addr78:
                              §§push("");
                              if(!_loc5_)
                              {
                                 §§push(§§pop() + §§pop());
                              }
                              §§pop().text = §§pop().getString(§§pop(),§§pop());
                              if(_loc4_ || _loc3_)
                              {
                                 var _loc3_:*;
                                 this.emptySlot.includeInLayout = _loc3_ = this._data.empty;
                                 this.emptySlot.visible = _loc3_;
                                 if(!_loc5_)
                                 {
                                    this.filledSlot.visible = this.filledSlot.includeInLayout = !this._data.empty;
                                    if(_loc4_)
                                    {
                                       §§push(this.attentionImage);
                                       if(!_loc5_)
                                       {
                                          this.attentionImage.includeInLayout = _loc3_ = this._data.canLevelUp;
                                          §§pop().visible = _loc3_;
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             §§push(this.expireImage);
                                             if(_loc4_)
                                             {
                                                this.expireImage.includeInLayout = _loc3_ = false;
                                                §§pop().visible = _loc3_;
                                                if(!(_loc5_ && Boolean(this)))
                                                {
                                                   addr417:
                                                   §§push(this._data);
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(§§pop().empty);
                                                      if(_loc4_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc5_)
                                                            {
                                                               this.serviceImage.dynaBmpSourceName = this._data.departmentGfxId.toString();
                                                               if(_loc4_ || Boolean(this))
                                                               {
                                                               }
                                                               addr442:
                                                            }
                                                            addr449:
                                                            §§push(this.badgeImage);
                                                            if(_loc4_)
                                                            {
                                                               §§pop().dynaBmpSourceName = this._data.profSpecialisationGfxId.toString();
                                                               if(!(_loc5_ && Boolean(_loc1_)))
                                                               {
                                                                  addr465:
                                                                  §§push(ResourceManager.getInstance());
                                                                  §§push("rcl.professions");
                                                                  if(!_loc5_)
                                                                  {
                                                                     addr487:
                                                                     addr496:
                                                                     addr470:
                                                                     §§push("");
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                     }
                                                                     §§push(§§pop().getString(§§pop(),§§pop()));
                                                                     if(!(_loc5_ && Boolean(_loc2_)))
                                                                     {
                                                                        addr495:
                                                                        §§push(§§pop());
                                                                     }
                                                                     _loc2_ = §§pop();
                                                                     if(_loc4_ || Boolean(this))
                                                                     {
                                                                     }
                                                                     §§push(this.attentionImage);
                                                                  }
                                                                  §§push("rcl.professions.");
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     addr485:
                                                                     §§push(§§pop() + this._data.profSpecialisationLocaId.toString());
                                                                  }
                                                                  §§goto(addr487);
                                                               }
                                                            }
                                                            addr506:
                                                            §§push(StringUtil);
                                                            §§push(ResourceManager.getInstance());
                                                            §§push("rcl.tooltips.departmentBook");
                                                            if(!_loc5_)
                                                            {
                                                               addr519:
                                                               §§push("");
                                                               if(!_loc5_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                               }
                                                               §§pop().toolTip = §§pop().substitute(§§pop().getString(§§pop(),§§pop() + ""),_loc2_);
                                                               if(!(_loc5_ && _loc3_))
                                                               {
                                                                  §§goto(addr487);
                                                               }
                                                            }
                                                            §§push("rcl.tooltips.departmentBook.specialization");
                                                            if(_loc4_)
                                                            {
                                                            }
                                                            §§goto(addr519);
                                                         }
                                                         else
                                                         {
                                                            §§push(this.profImage);
                                                            if(!(_loc5_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(this._data);
                                                               if(!(_loc5_ && _loc3_))
                                                               {
                                                                  addr387:
                                                                  §§push(§§pop().profLib);
                                                                  if(_loc4_ || Boolean(_loc1_))
                                                                  {
                                                                     §§pop().dynaLibName = §§pop();
                                                                     if(_loc4_ || _loc3_)
                                                                     {
                                                                        addr382:
                                                                        §§push(this.profImage);
                                                                     }
                                                                  }
                                                                  §§pop().dynaBmpSourceName = §§pop();
                                                                  if(_loc5_ && _loc3_)
                                                                  {
                                                                  }
                                                               }
                                                               addr386:
                                                               §§goto(addr387);
                                                               §§push(§§pop().profImage);
                                                            }
                                                         }
                                                         §§goto(addr386);
                                                         §§push(this._data);
                                                      }
                                                   }
                                                   if(§§pop().operationsLeft > 0)
                                                   {
                                                      if(_loc4_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      §§goto(addr449);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.nameDisplay);
                                                   }
                                                   §§pop().styleName = "specialistSlotNameOperationLow";
                                                   if(!_loc5_)
                                                   {
                                                      §§goto(addr449);
                                                   }
                                                   §§goto(addr465);
                                                }
                                             }
                                             addr576:
                                             §§push(ResourceManager.getInstance());
                                             §§push("rcl.tooltips.departmentBook");
                                             if(!_loc5_)
                                             {
                                                addr588:
                                                §§push("");
                                                if(_loc4_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                }
                                                §§pop().toolTip = §§pop().getString(§§pop(),§§pop() + "");
                                             }
                                             §§push("rcl.tooltips.departmentBook.noMoreOperations");
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr588);
                                          }
                                          addr207:
                                          §§push(ResourceManager.getInstance());
                                          if(!_loc5_)
                                          {
                                             §§push("rcl.emergencybook.layer");
                                             if(_loc4_)
                                             {
                                                §§push("");
                                                if(!(_loc5_ && Boolean(_loc1_)))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc5_)
                                                   {
                                                      §§push("emergencybook.layer.department.");
                                                      if(_loc4_)
                                                      {
                                                         §§push(this._data);
                                                         if(!(_loc5_ && _loc3_))
                                                         {
                                                            §§push(§§pop().profDepartment);
                                                            if(!(_loc5_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(!(_loc5_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(§§pop().getString(§§pop(),§§pop()));
                                                                  if(!(_loc5_ && _loc3_))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc4_ || Boolean(_loc2_))
                                                                     {
                                                                        _loc1_ = §§pop();
                                                                        if(!(_loc5_ && Boolean(this)))
                                                                        {
                                                                           this.emptySlot.toolTip = StringUtil.substitute(ResourceManager.getInstance().getString("rcl.tooltips.departmentBook" + "","rcl.tooltips.departmentBook.freeSlot" + ""),_loc1_);
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§push(this.infoIcon);
                                                                              if(!(_loc5_ && Boolean(_loc1_)))
                                                                              {
                                                                                 §§push(true);
                                                                                 if(!(_loc5_ && Boolean(_loc2_)))
                                                                                 {
                                                                                    §§pop().visible = §§pop();
                                                                                    if(_loc5_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr324:
                                                                                 §§push(false);
                                                                              }
                                                                              §§pop().visible = §§pop();
                                                                              if(_loc5_ && Boolean(this))
                                                                              {
                                                                              }
                                                                              addr574:
                                                                              §§goto(addr576);
                                                                              §§push(this.expireImage);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr496);
                                                                  }
                                                                  §§goto(addr495);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr485);
                                                      }
                                                      §§goto(addr487);
                                                   }
                                                   §§goto(addr465);
                                                }
                                                §§goto(addr485);
                                             }
                                             §§goto(addr470);
                                          }
                                          §§goto(addr465);
                                       }
                                       §§push(ResourceManager.getInstance());
                                       §§push("rcl.tooltips.departmentBook");
                                       if(_loc4_)
                                       {
                                          addr556:
                                          §§push("");
                                          if(_loc4_ || Boolean(_loc1_))
                                          {
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§pop().toolTip = §§pop().getString(§§pop(),§§pop() + "");
                                          if(!(_loc5_ && Boolean(this)))
                                          {
                                             §§goto(addr574);
                                          }
                                       }
                                       §§push("rcl.tooltips.departmentBook.leveledUp");
                                       if(_loc5_ && Boolean(_loc2_))
                                       {
                                       }
                                       §§goto(addr556);
                                    }
                                 }
                                 §§goto(addr506);
                                 §§push(this.badgeImage);
                              }
                              this.emptySlot.toolTip = ResourceManager.getInstance().getString("rcl.tooltips.departmentBook" + "","rcl.tooltips.departmentBook.freeSlotAcademyDeactive" + "");
                              if(_loc5_)
                              {
                                 §§goto(addr382);
                              }
                              else
                              {
                                 addr347:
                              }
                           }
                           §§push("rcl.booklayer.departmentBook.professionalSlot.free");
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() + "");
                           }
                           §§goto(addr78);
                        }
                        §§push(this.nameDisplay);
                        if(_loc4_ || Boolean(this))
                        {
                           §§pop().text = this._data.name;
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr417);
                              §§push(this._data);
                           }
                           §§goto(addr487);
                        }
                        addr431:
                        §§push("specialistSlotName");
                        if(_loc4_)
                        {
                           §§pop().styleName = §§pop();
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr442);
                           }
                        }
                        else
                        {
                           §§goto(addr417);
                        }
                        §§goto(addr465);
                     }
                     §§push(this._data);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop().activeAcademy);
                     }
                     §§goto(addr417);
                  }
                  return;
               }
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§goto(addr207);
                  }
                  §§goto(addr347);
               }
               else
               {
                  §§push(this.infoIcon);
               }
               §§goto(addr324);
            }
            §§push(this.nameDisplay);
            if(_loc4_)
            {
               §§goto(addr431);
            }
            else
            {
               §§goto(addr417);
            }
         }
         §§goto(addr347);
      }
      
      private function handleClick(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._data)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr31);
         }
         dispatchEvent(new Event(SLOT_CLICKED,true));
         addr31:
      }
      
      private function _DepartmentSlotItemrenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_VGroup1_c()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            _loc1_.id = "emptySlot";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr69);
                  }
               }
            }
            §§goto(addr86);
         }
         BindingManager.executeBindings(this,"emptySlot",this.emptySlot);
         addr69:
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr86:
            this.emptySlot = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.gap = -5;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_StickyNoteComponent1_c(),this._DepartmentSlotItemrenderer_Group2_c()];
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.tapeTop = true;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.height = 140;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._DepartmentSlotItemrenderer_Array5_c);
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr81);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr81:
               _loc1_.document = this;
               §§goto(addr84);
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_Array5_c() : Array
      {
         return [this._DepartmentSlotItemrenderer_VGroup2_c()];
      }
      
      private function _DepartmentSlotItemrenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr86:
                  _loc1_.document = this;
               }
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_BriskImageDynaLib1_i()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr86);
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "big_badges";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "";
               if(_loc2_)
               {
                  _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                  if(!_loc3_)
                  {
                     _loc1_.id = "serviceImage";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr79);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         this.serviceImage = _loc1_;
         if(!_loc3_)
         {
            addr73:
            BindingManager.executeBindings(this,"serviceImage",this.serviceImage);
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = 44;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_HGroup1_c(),this._DepartmentSlotItemrenderer_LocaLabel1_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 8;
               if(_loc3_)
               {
                  _loc1_.right = 8;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr98);
                  }
               }
            }
            addr95:
            _loc1_.document = this;
            §§goto(addr98);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_BriskImageDynaLib2_c(),this._DepartmentSlotItemrenderer_BriskImageDynaLib3_c(),this._DepartmentSlotItemrenderer_BriskImageDynaLib4_c()];
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr95);
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_left";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
         if(!(_loc3_ && _loc2_))
         {
            addr48:
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            addr66:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_right";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr61);
               }
            }
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr100);
            }
            _loc1_.styleName = "emergencySlotClickLabel";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
         }
         _loc1_.id = "clickLabel";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  addr79:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr89:
                     this.clickLabel = _loc1_;
                     if(_loc3_)
                     {
                        BindingManager.executeBindings(this,"clickLabel",this.clickLabel);
                     }
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr89);
         }
         addr100:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_Group4_i(),this._DepartmentSlotItemrenderer_Group5_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.id = "filledSlot";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            this.filledSlot = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"filledSlot",this.filledSlot);
         addr88:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = 12;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_StickyNoteComponent2_c()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr107);
               }
            }
            _loc1_.id = "nameGroup";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr107);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr101);
            }
         }
         this.nameGroup = _loc1_;
         if(!_loc2_)
         {
            addr101:
            BindingManager.executeBindings(this,"nameGroup",this.nameGroup);
            §§goto(addr107);
         }
         addr107:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 93;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 60;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.bottom = -10;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr92:
                  _loc1_.document = this;
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc3_)
               {
               }
               addr87:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr92);
                  }
               }
            }
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._DepartmentSlotItemrenderer_Array11_c);
            if(_loc3_)
            {
               §§goto(addr87);
            }
            §§goto(addr92);
         }
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_Array11_c() : Array
      {
         return [this._DepartmentSlotItemrenderer_LocaLabel2_i()];
      }
      
      private function _DepartmentSlotItemrenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.showTruncationTip = true;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr83:
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  this.nameDisplay = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"nameDisplay",this.nameDisplay);
                  }
               }
               §§goto(addr104);
            }
            §§goto(addr56);
         }
         _loc1_.maxDisplayedLines = 1;
         if(!(_loc3_ && _loc3_))
         {
            addr56:
            _loc1_.styleName = "specialistSlotName";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "nameDisplay";
               if(!_loc3_)
               {
                  §§goto(addr71);
               }
               §§goto(addr83);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _DepartmentSlotItemrenderer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr87);
            }
            _loc1_.mxmlContent = [this._DepartmentSlotItemrenderer_BriskImageDynaLib5_i(),this._DepartmentSlotItemrenderer_BriskMCDynaLib1_c(),this._DepartmentSlotItemrenderer_BriskImageDynaLib6_i(),this._DepartmentSlotItemrenderer_BriskImageDynaLib7_i(),this._DepartmentSlotItemrenderer_BriskImageDynaLib8_i()];
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr84:
               _loc1_.document = this;
               §§goto(addr87);
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.top = 8;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr94:
                  this.profImage = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr110);
               }
               _loc1_.dynaBmpSourceName = "polaroid_friend";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "profImage";
                  if(_loc3_)
                  {
                  }
                  addr110:
                  return _loc1_;
               }
               §§goto(addr67);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr94);
            }
            §§goto(addr67);
         }
         BindingManager.executeBindings(this,"profImage",this.profImage);
         §§goto(addr67);
      }
      
      private function _DepartmentSlotItemrenderer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.top = -5;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 60;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               addr83:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr88);
                  }
               }
               §§goto(addr88);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr83);
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "diagonal_badges";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.left = 0;
                  if(_loc3_)
                  {
                     _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr82:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr109:
                     BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
                  }
                  this.badgeImage = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr109);
                  }
               }
               _loc1_.dynaBmpSourceName = "";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr109);
            }
            return _loc1_;
         }
         _loc1_.id = "badgeImage";
         if(_loc3_ || Boolean(this))
         {
         }
         §§goto(addr82);
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.right = 0;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.dynaBmpSourceName = "people_indicator_expire";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr98);
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr83);
         }
         _loc1_.id = "expireImage";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr83:
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                     addr93:
                     this.expireImage = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
            }
            §§goto(addr93);
         }
         addr98:
         BindingManager.executeBindings(this,"expireImage",this.expireImage);
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr115);
         }
         _loc1_.top = 0;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.right = 0;
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_levelUp_mini";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr109);
            }
         }
         _loc1_.id = "attentionImage";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr109);
            }
            this.attentionImage = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr109:
               BindingManager.executeBindings(this,"attentionImage",this.attentionImage);
               §§goto(addr115);
            }
         }
         addr115:
         return _loc1_;
      }
      
      private function _DepartmentSlotItemrenderer_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.bottom = 62;
               if(_loc2_)
               {
                  _loc1_.right = 24;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.id = "infoIcon";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr78:
                     this.infoIcon = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr83:
               BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr78);
         }
         §§goto(addr83);
      }
      
      public function ___DepartmentSlotItemrenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___DepartmentSlotItemrenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleClick();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get attentionImage() : BriskImageDynaLib
      {
         return this._1422826205attentionImage;
      }
      
      public function set attentionImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1422826205attentionImage;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1422826205attentionImage = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attentionImage",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImage() : BriskImageDynaLib
      {
         return this._1060367224badgeImage;
      }
      
      public function set badgeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1060367224badgeImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1060367224badgeImage = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get clickLabel() : LocaLabel
      {
         return this._795017652clickLabel;
      }
      
      public function set clickLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._795017652clickLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"clickLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._795017652clickLabel = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         addr73:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1420004117emptySlot = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emptySlot",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get expireImage() : BriskImageDynaLib
      {
         return this._116713604expireImage;
      }
      
      public function set expireImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._116713604expireImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._116713604expireImage = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"expireImage",_loc2_,param1));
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
               if(_loc4_)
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
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177606215infoIcon;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._177606215infoIcon = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
            }
         }
         addr68:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1844466615nameDisplay = param1;
                  if(_loc3_ || _loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameDisplay",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get nameGroup() : Group
      {
         return this._1211656884nameGroup;
      }
      
      public function set nameGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1211656884nameGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1211656884nameGroup = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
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
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"profImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1034926718profImage = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get serviceImage() : BriskImageDynaLib
      {
         return this._339532710serviceImage;
      }
      
      public function set serviceImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._339532710serviceImage;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._339532710serviceImage = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"serviceImage",_loc2_,param1));
         addr68:
      }
   }
}

