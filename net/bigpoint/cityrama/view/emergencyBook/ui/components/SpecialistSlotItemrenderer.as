package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class SpecialistSlotItemrenderer extends ItemRenderer
   {
      public static const SPECIALIST_SLOT_CLICKED:String = "SPECIALIST_SLOT_CLICKED";
      
      public static const SPECIALIST_REMOVE_CLICKED:String = "SPECIALIST_REMOVE_CLICKED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         SPECIALIST_SLOT_CLICKED = "SPECIALIST_SLOT_CLICKED";
         if(_loc1_ || _loc2_)
         {
            SPECIALIST_REMOVE_CLICKED = "SPECIALIST_REMOVE_CLICKED";
         }
      }
      
      private var _1474880769assignButton:MultistateButton;
      
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _1420004117emptySlot:Group;
      
      private var _76117376filledSlot:Group;
      
      private var _1844466615nameDisplay:LocaLabel;
      
      private var _1034926718profImage:BriskImageDynaLib;
      
      private var _1339123498removeButton:DynamicImageButton;
      
      private var _1042337429requiredLabel:LocaLabel;
      
      private var _339532710serviceImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalSlotVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SpecialistSlotItemrenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.autoDrawBackground = false;
                  if(_loc1_)
                  {
                     this.width = 137;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr65);
                  }
                  this.percentHeight = 100;
                  if(_loc1_)
                  {
                     addr65:
                     this.mxmlContent = [this._SpecialistSlotItemrenderer_Group1_i(),this._SpecialistSlotItemrenderer_Group3_i()];
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr98);
                  }
               }
            }
         }
         this.addEventListener("click",this.___SpecialistSlotItemrenderer_ItemRenderer1_click);
         if(!(_loc2_ && _loc1_))
         {
            addr98:
            this.addEventListener("creationComplete",this.___SpecialistSlotItemrenderer_ItemRenderer1_creationComplete);
            return;
         }
         §§goto(addr65);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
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
      
      private function handleClick(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this._data);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(!(_loc2_ && Boolean(param1)))
               {
                  addr65:
                  if(!§§pop())
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                     addr64:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        dispatchEvent(new Event(SPECIALIST_SLOT_CLICKED,true));
                     }
                  }
                  §§goto(addr79);
               }
               §§pop();
               if(_loc3_)
               {
               }
               addr79:
               return;
            }
            addr56:
            §§push(§§pop().empty);
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr64);
            }
            §§goto(addr65);
         }
         §§goto(addr56);
         §§push(this._data);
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
                  if(_loc3_ || _loc3_)
                  {
                     this._data = param1 as ProfessionalSlotVo;
                     if(_loc2_)
                     {
                     }
                     addr65:
                     invalidateProperties();
                  }
               }
            }
            §§goto(addr67);
         }
         this._dataIsDirty = true;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr65);
         }
         addr67:
      }
      
      override protected function commitProperties() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         if(_loc8_ || Boolean(_loc3_))
         {
            super.commitProperties();
            if(!(_loc9_ && Boolean(this)))
            {
               §§push(this._dataIsDirty);
               if(!_loc9_)
               {
                  if(§§pop())
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        this._dataIsDirty = false;
                        if(!_loc9_)
                        {
                           this.emptySlot.visible = this.emptySlot.includeInLayout = this._data.empty;
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                           addr850:
                           §§push(_loc3_);
                           if(_loc8_)
                           {
                              addr846:
                              §§push(§§pop().replace("{1}",_loc6_));
                           }
                           _loc3_ = §§pop();
                           if(!(_loc9_ && Boolean(_loc1_)))
                           {
                              addr858:
                              toolTip = _loc3_;
                           }
                        }
                        addr127:
                        §§push(ResourceManager.getInstance());
                        if(_loc8_)
                        {
                           §§push("rcl.emergencybook.layer");
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              §§push("");
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc8_)
                                 {
                                    §§push("rcl.emergencybook.layer.requiredGrade");
                                    if(_loc8_)
                                    {
                                       §§push("");
                                       if(!_loc9_)
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc9_)
                                          {
                                             §§push(§§pop().getString(§§pop(),§§pop()));
                                             if(_loc8_)
                                             {
                                                §§push(§§pop());
                                                if(!(_loc9_ && Boolean(this)))
                                                {
                                                   _loc1_ = §§pop();
                                                   if(!_loc9_)
                                                   {
                                                      §§push(ResourceManager.getInstance());
                                                      if(!(_loc9_ && Boolean(_loc3_)))
                                                      {
                                                         §§push("rcl.professions");
                                                         if(!_loc9_)
                                                         {
                                                            §§push("");
                                                            if(_loc8_ || Boolean(_loc1_))
                                                            {
                                                            }
                                                            addr521:
                                                            §§push(§§pop().getString(§§pop(),§§pop()));
                                                            if(_loc8_ || Boolean(_loc3_))
                                                            {
                                                               addr529:
                                                               §§push(§§pop());
                                                               if(_loc8_)
                                                               {
                                                                  _loc4_ = §§pop();
                                                                  if(_loc8_)
                                                                  {
                                                                     addr537:
                                                                     §§push(this.badgeImage);
                                                                     §§push(LocaUtils);
                                                                     §§push("rcl.tooltips.departmentBook");
                                                                     if(_loc8_)
                                                                     {
                                                                        addr555:
                                                                        §§push("");
                                                                        if(!_loc9_)
                                                                        {
                                                                           §§push(§§pop() + §§pop());
                                                                        }
                                                                        §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),[_loc4_]);
                                                                        if(!(_loc9_ && Boolean(_loc1_)))
                                                                        {
                                                                           addr566:
                                                                           §§push(ResourceManager.getInstance());
                                                                           if(_loc9_)
                                                                           {
                                                                           }
                                                                           addr714:
                                                                           §§push("rcl.tooltips.emergencyLayer");
                                                                           if(!_loc9_)
                                                                           {
                                                                              addr717:
                                                                              §§push("");
                                                                              if(!_loc9_)
                                                                              {
                                                                                 §§push(§§pop() + §§pop());
                                                                                 if(_loc9_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr786:
                                                                              §§push(§§pop().getString(§§pop(),§§pop()));
                                                                              if(!(_loc9_ && Boolean(this)))
                                                                              {
                                                                                 addr794:
                                                                                 §§push(§§pop());
                                                                                 if(_loc8_ || Boolean(_loc1_))
                                                                                 {
                                                                                    addr802:
                                                                                    _loc3_ = §§pop();
                                                                                    if(!(_loc9_ && Boolean(_loc1_)))
                                                                                    {
                                                                                       addr810:
                                                                                       §§push(_loc3_);
                                                                                       if(!(_loc9_ && Boolean(_loc1_)))
                                                                                       {
                                                                                          addr818:
                                                                                          §§push("{0}");
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             addr821:
                                                                                             §§push(_loc5_);
                                                                                             if(!_loc9_)
                                                                                             {
                                                                                                addr824:
                                                                                                §§push(§§pop().replace(§§pop(),§§pop()));
                                                                                                if(_loc8_)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr846);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr850);
                                                                           }
                                                                           addr781:
                                                                           §§push("rcl.tooltips.emergencyLayer.notOptimalAssigned");
                                                                           if(_loc8_)
                                                                           {
                                                                              addr785:
                                                                              §§push(§§pop() + "");
                                                                           }
                                                                           §§goto(addr786);
                                                                        }
                                                                     }
                                                                     §§push("rcl.tooltips.departmentBook.specialization");
                                                                     if(!(_loc9_ && Boolean(this)))
                                                                     {
                                                                        §§push(§§pop() + "");
                                                                     }
                                                                     §§goto(addr555);
                                                                  }
                                                                  addr637:
                                                                  §§push(ResourceManager.getInstance());
                                                                  if(_loc8_)
                                                                  {
                                                                     §§push("rcl.professions");
                                                                     if(_loc8_ || Boolean(_loc2_))
                                                                     {
                                                                        addr649:
                                                                        §§push("");
                                                                        if(_loc8_ || Boolean(_loc1_))
                                                                        {
                                                                           addr657:
                                                                           §§push(§§pop() + §§pop());
                                                                           if(_loc8_ || Boolean(this))
                                                                           {
                                                                           }
                                                                           addr772:
                                                                           §§push("");
                                                                           if(_loc8_ || Boolean(_loc2_))
                                                                           {
                                                                              addr780:
                                                                              §§goto(addr781);
                                                                              §§push(§§pop() + §§pop());
                                                                           }
                                                                           §§goto(addr786);
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr714);
                                                               }
                                                               addr828:
                                                               _loc3_ = §§pop();
                                                               if(_loc8_ || Boolean(_loc2_))
                                                               {
                                                                  §§goto(addr850);
                                                               }
                                                            }
                                                            addr629:
                                                            _loc5_ = §§pop();
                                                            if(_loc8_ || Boolean(this))
                                                            {
                                                               §§goto(addr637);
                                                            }
                                                            §§push(ResourceManager.getInstance());
                                                            if(_loc9_)
                                                            {
                                                            }
                                                            §§goto(addr714);
                                                         }
                                                         §§push("rcl.tooltips.emergencyLayer.optimalAssigned");
                                                         if(_loc8_ || Boolean(_loc1_))
                                                         {
                                                            §§push("");
                                                            if(_loc9_ && Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr785);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr780);
                                                         }
                                                      }
                                                      addr570:
                                                      §§push("rcl.professions");
                                                      if(!(_loc9_ && Boolean(_loc2_)))
                                                      {
                                                         §§push("");
                                                         if(!_loc9_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc8_ || Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr649);
                                                         }
                                                      }
                                                      §§push("rcl.professions.");
                                                      if(!_loc9_)
                                                      {
                                                         §§push(this._data);
                                                         if(!(_loc9_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(§§pop().reqSpecialisationLocaId);
                                                            if(!(_loc9_ && Boolean(_loc3_)))
                                                            {
                                                               addr609:
                                                               §§push(§§pop() + §§pop().toString());
                                                               if(!(_loc9_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop().getString(§§pop(),§§pop()));
                                                                  if(!(_loc9_ && Boolean(this)))
                                                                  {
                                                                     addr626:
                                                                     §§push(§§pop());
                                                                     if(_loc8_)
                                                                     {
                                                                        §§goto(addr629);
                                                                     }
                                                                     addr753:
                                                                     _loc3_ = §§pop();
                                                                     if(_loc8_ || Boolean(this))
                                                                     {
                                                                        addr761:
                                                                     }
                                                                     §§goto(addr810);
                                                                  }
                                                                  addr691:
                                                                  _loc6_ = §§pop();
                                                                  if(_loc8_ || Boolean(_loc2_))
                                                                  {
                                                                     addr699:
                                                                     §§push(this._data.reqSpecialisationLocaId);
                                                                     if(_loc8_)
                                                                     {
                                                                        addr704:
                                                                        if(§§pop() == this._data.profSpecialisationLocaId)
                                                                        {
                                                                           if(!_loc9_)
                                                                           {
                                                                              §§goto(addr629);
                                                                           }
                                                                           §§goto(addr810);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ResourceManager.getInstance());
                                                                        }
                                                                     }
                                                                     §§goto(addr802);
                                                                  }
                                                                  §§goto(addr761);
                                                               }
                                                               addr680:
                                                               §§push(§§pop().getString(§§pop(),§§pop()));
                                                               if(_loc8_ || Boolean(_loc2_))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc8_)
                                                                  {
                                                                     §§goto(addr691);
                                                                  }
                                                                  §§goto(addr753);
                                                               }
                                                               §§goto(addr828);
                                                            }
                                                            addr676:
                                                            §§push(§§pop() + §§pop().toString());
                                                            if(_loc8_)
                                                            {
                                                               §§goto(addr680);
                                                            }
                                                            §§goto(addr780);
                                                         }
                                                         addr675:
                                                         §§goto(addr676);
                                                         §§push(§§pop().profSpecialisationLocaId);
                                                      }
                                                      §§goto(addr785);
                                                   }
                                                   §§goto(addr858);
                                                }
                                                addr272:
                                                _loc1_ = §§pop();
                                                if(_loc8_ || Boolean(_loc1_))
                                                {
                                                   addr280:
                                                   §§push(_loc1_);
                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("{1}");
                                                      if(_loc8_)
                                                      {
                                                         §§push(§§pop().replace(§§pop(),this._data.reqSecurityGrade.toString()));
                                                         if(_loc8_)
                                                         {
                                                         }
                                                         addr377:
                                                         _loc3_ = §§pop();
                                                         if(!(_loc9_ && Boolean(_loc2_)))
                                                         {
                                                            this.toolTip = _loc3_;
                                                            if(_loc9_ && Boolean(_loc1_))
                                                            {
                                                               §§goto(addr566);
                                                            }
                                                         }
                                                         §§goto(addr699);
                                                      }
                                                      §§goto(addr846);
                                                   }
                                                   §§goto(addr529);
                                                }
                                                §§goto(addr858);
                                             }
                                             _loc1_ = §§pop();
                                             if(_loc8_)
                                             {
                                                this.requiredLabel.text = _loc1_;
                                                if(_loc8_)
                                                {
                                                }
                                             }
                                             §§goto(addr637);
                                          }
                                          addr335:
                                          §§push(§§pop().getString(§§pop(),§§pop()));
                                          if(!(_loc9_ && Boolean(_loc2_)))
                                          {
                                             §§push(§§pop());
                                             if(_loc8_)
                                             {
                                                _loc3_ = §§pop();
                                                if(!_loc9_)
                                                {
                                                   §§push(_loc3_);
                                                   if(_loc8_ || Boolean(_loc3_))
                                                   {
                                                      addr357:
                                                      §§push("{0}");
                                                      if(_loc8_)
                                                      {
                                                         §§push(_loc2_);
                                                         if(!(_loc9_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(§§pop().replace(§§pop(),§§pop()));
                                                            if(!(_loc9_ && Boolean(_loc2_)))
                                                            {
                                                               §§goto(addr377);
                                                            }
                                                            §§goto(addr704);
                                                         }
                                                         §§goto(addr846);
                                                      }
                                                      §§goto(addr821);
                                                   }
                                                   §§goto(addr529);
                                                }
                                                else
                                                {
                                                   addr469:
                                                   §§push(ResourceManager.getInstance());
                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("rcl.professions");
                                                      if(_loc8_ || Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr566);
                                             }
                                             §§goto(addr753);
                                          }
                                          §§goto(addr846);
                                       }
                                       addr739:
                                       §§push(§§pop() + §§pop());
                                       if(!_loc9_)
                                       {
                                          addr742:
                                          §§push(§§pop().getString(§§pop(),§§pop()));
                                          if(!(_loc9_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop());
                                             if(!_loc9_)
                                             {
                                                §§goto(addr753);
                                             }
                                             else
                                             {
                                                §§goto(addr802);
                                             }
                                          }
                                          §§goto(addr818);
                                       }
                                       else
                                       {
                                          §§goto(addr785);
                                       }
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       §§push("rcl.professions.");
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                          §§push(this._data);
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop().reqSpecialisationLocaId);
                                             if(_loc8_)
                                             {
                                                §§push(§§pop() + §§pop().toString());
                                                if(_loc8_)
                                                {
                                                   §§push(§§pop().getString(§§pop(),§§pop()));
                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc8_)
                                                      {
                                                         _loc2_ = §§pop();
                                                         if(_loc8_ || Boolean(_loc1_))
                                                         {
                                                            §§push(_loc1_);
                                                            if(_loc8_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                            §§goto(addr626);
                                                         }
                                                      }
                                                      §§goto(addr357);
                                                   }
                                                   §§push("{0}");
                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(_loc2_);
                                                      if(_loc8_)
                                                      {
                                                         §§push(§§pop().replace(§§pop(),§§pop()));
                                                         if(!(_loc9_ && Boolean(this)))
                                                         {
                                                            §§goto(addr272);
                                                         }
                                                         §§goto(addr794);
                                                      }
                                                      §§goto(addr824);
                                                   }
                                                   §§goto(addr821);
                                                }
                                                §§goto(addr335);
                                             }
                                             addr512:
                                             §§push(§§pop() + §§pop().toString());
                                             if(!(_loc9_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr521);
                                             }
                                             §§goto(addr742);
                                          }
                                          addr504:
                                          §§push(§§pop().profSpecialisationLocaId);
                                          if(!(_loc9_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr512);
                                          }
                                          §§goto(addr609);
                                       }
                                       addr318:
                                       §§push(§§pop() + §§pop());
                                       if(_loc8_)
                                       {
                                          §§push("rcl.tooltips.emergencyLayer.clickToAssign");
                                          if(_loc8_ || Boolean(_loc2_))
                                          {
                                             §§push("");
                                             if(!_loc9_)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(_loc8_)
                                                {
                                                   §§goto(addr335);
                                                }
                                                §§goto(addr609);
                                             }
                                             §§goto(addr739);
                                          }
                                       }
                                       §§goto(addr717);
                                    }
                                    §§goto(addr772);
                                 }
                                 §§push("rcl.professions.");
                                 if(_loc9_ && Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr780);
                              }
                              §§goto(addr675);
                              §§push(this._data);
                           }
                           §§push("");
                           if(!_loc9_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!_loc9_)
                              {
                                 §§push("rcl.professions.");
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    §§push(this._data);
                                    if(_loc8_)
                                    {
                                       §§goto(addr504);
                                    }
                                    §§goto(addr675);
                                 }
                                 §§goto(addr657);
                              }
                              §§goto(addr566);
                           }
                           §§goto(addr780);
                        }
                        §§push("rcl.tooltips.emergencyLayer");
                        if(!(_loc9_ && Boolean(_loc2_)))
                        {
                           §§goto(addr657);
                        }
                        §§goto(addr566);
                     }
                     addr440:
                     this.nameDisplay.text = this._data.name;
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        addr453:
                        §§push(this.badgeImage);
                        if(!(_loc9_ && Boolean(_loc2_)))
                        {
                           §§pop().dynaBmpSourceName = this._data.profSpecialisationGfxId.toString();
                           if(_loc8_)
                           {
                           }
                        }
                        §§goto(addr537);
                     }
                     §§goto(addr469);
                  }
                  return;
               }
               addr105:
               if(§§pop())
               {
                  if(_loc8_ || Boolean(_loc1_))
                  {
                     this.serviceImage.dynaBmpSourceName = this._data.reqSpecialisationGfxId.toString();
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        §§goto(addr127);
                     }
                     §§goto(addr280);
                  }
                  §§goto(addr850);
               }
               else
               {
                  §§push(this.profImage);
                  if(!_loc9_)
                  {
                     §§push(this._data);
                     if(_loc8_)
                     {
                        addr432:
                        §§push(§§pop().profLib);
                        if(_loc8_ || Boolean(this))
                        {
                           §§pop().dynaLibName = §§pop();
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              §§push(this.profImage);
                           }
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           §§goto(addr440);
                        }
                     }
                     addr431:
                     §§goto(addr432);
                     §§push(§§pop().profImage);
                  }
                  §§goto(addr431);
                  §§push(this._data);
               }
               §§goto(addr469);
            }
            §§push(ResourceManager.getInstance());
            if(_loc8_)
            {
               §§push("rcl.tooltips.emergencyLayer");
               if(!_loc9_)
               {
                  §§push("");
                  if(!_loc9_)
                  {
                     §§goto(addr318);
                  }
               }
               §§goto(addr717);
            }
            §§goto(addr570);
         }
         this.filledSlot.visible = this.filledSlot.includeInLayout = !this._data.empty;
         if(_loc8_)
         {
            §§push(this._data);
            if(_loc8_)
            {
               §§goto(addr105);
               §§push(§§pop().empty);
            }
            §§goto(addr699);
         }
         §§goto(addr453);
      }
      
      private function handleRemoveClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            dispatchEvent(new Event(SPECIALIST_REMOVE_CLICKED,true));
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.assignButton);
            §§push(ResourceManager.getInstance());
            §§push("rcl.emergencybook.layer");
            if(!(_loc1_ && _loc1_))
            {
               addr44:
               §§push("");
               if(!_loc1_)
               {
                  §§push(§§pop() + §§pop());
               }
               §§pop().label = §§pop().getString(§§pop(),§§pop());
            }
            §§push("rcl.emergencybook.layer.click");
            if(!_loc1_)
            {
               §§push(§§pop() + "");
            }
            §§goto(addr44);
         }
      }
      
      private function _SpecialistSlotItemrenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_VGroup1_c()];
                  if(_loc3_)
                  {
                  }
                  addr65:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
                  this.emptySlot = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr86);
               }
               BindingManager.executeBindings(this,"emptySlot",this.emptySlot);
               §§goto(addr86);
            }
            _loc1_.id = "emptySlot";
            if(_loc2_)
            {
               §§goto(addr65);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr65);
         }
         addr86:
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.gap = -10;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_StickyNoteComponent1_c(),this._SpecialistSlotItemrenderer_Group2_c()];
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr85);
         }
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.tapeTop = true;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr59);
         }
         _loc1_.height = 140;
         if(_loc3_ || _loc2_)
         {
            addr59:
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._SpecialistSlotItemrenderer_Array4_c);
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         addr67:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_Array4_c() : Array
      {
         return [this._SpecialistSlotItemrenderer_VGroup2_c()];
      }
      
      private function _SpecialistSlotItemrenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr77:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            addr82:
            _loc1_.document = this;
            §§goto(addr85);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr85:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_BriskImageDynaLib1_i(),this._SpecialistSlotItemrenderer_LocaLabel1_i()];
         if(_loc2_)
         {
            §§goto(addr77);
         }
         §§goto(addr82);
      }
      
      private function _SpecialistSlotItemrenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "big_badges";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
         if(_loc2_)
         {
            _loc1_.id = "serviceImage";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr61);
                  }
               }
               §§goto(addr78);
            }
            addr61:
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr78:
               this.serviceImage = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr88:
                  BindingManager.executeBindings(this,"serviceImage",this.serviceImage);
               }
            }
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _SpecialistSlotItemrenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr39);
         }
         _loc1_.maxDisplayedLines = 3;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr39:
            _loc1_.styleName = "requiredSpecialistSlot";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.text = "DEV: Required Firefighter level 3";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "requiredLabel";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr98);
               }
               addr81:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr98);
               }
               §§goto(addr108);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr81);
               }
            }
            §§goto(addr98);
         }
         addr98:
         this.requiredLabel = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr108:
            BindingManager.executeBindings(this,"requiredLabel",this.requiredLabel);
         }
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_MultistateButton1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr48);
            }
         }
         addr48:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.styleName = "emergencySlotButton";
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.label = "";
                        if(_loc2_)
                        {
                        }
                     }
                     addr93:
                     BindingManager.executeBindings(this,"assignButton",this.assignButton);
                  }
                  addr83:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr88:
                     this.assignButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr93);
               }
               _loc1_.id = "assignButton";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr88);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr83);
            }
            §§goto(addr93);
         }
         §§goto(addr88);
      }
      
      private function _SpecialistSlotItemrenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 165;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_StickyNoteComponent2_c(),this._SpecialistSlotItemrenderer_BriskImageDynaLib2_i(),this._SpecialistSlotItemrenderer_BriskImageDynaLib3_i(),this._SpecialistSlotItemrenderer_Group4_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr65);
            }
            _loc1_.id = "filledSlot";
            if(!_loc2_)
            {
               addr65:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr103);
                  }
               }
               this.filledSlot = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr103);
            }
         }
         BindingManager.executeBindings(this,"filledSlot",this.filledSlot);
         addr103:
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 93;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.height = 60;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         addr64:
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._SpecialistSlotItemrenderer_Array8_c);
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _SpecialistSlotItemrenderer_Array8_c() : Array
      {
         return [this._SpecialistSlotItemrenderer_LocaLabel2_i()];
      }
      
      private function _SpecialistSlotItemrenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 35;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_)
                  {
                  }
                  addr84:
                  this.nameDisplay = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr100);
               }
               addr57:
               _loc1_.id = "nameDisplay";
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
                     addr100:
                     return _loc1_;
                  }
               }
               §§goto(addr84);
            }
            addr94:
            BindingManager.executeBindings(this,"nameDisplay",this.nameDisplay);
            §§goto(addr84);
         }
         _loc1_.styleName = "specialistSlotName";
         if(!_loc2_)
         {
            §§goto(addr57);
         }
         §§goto(addr94);
      }
      
      private function _SpecialistSlotItemrenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_)
            {
            }
            addr84:
            BindingManager.executeBindings(this,"profImage",this.profImage);
            §§goto(addr90);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "polaroid_friend";
            if(_loc3_)
            {
               _loc1_.id = "profImage";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr90:
                     return _loc1_;
                  }
               }
               §§goto(addr84);
            }
            addr74:
            this.profImage = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr74);
         }
         §§goto(addr84);
      }
      
      private function _SpecialistSlotItemrenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "diagonal_badges";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.left = 0;
                  if(_loc2_)
                  {
                     _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr93:
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        addr98:
                        this.badgeImage = _loc1_;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr109);
                     }
                  }
                  BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
                  §§goto(addr109);
               }
               _loc1_.dynaBmpSourceName = "";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr93);
            }
            addr88:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr93);
               }
               addr109:
               return _loc1_;
            }
            §§goto(addr98);
         }
         _loc1_.id = "badgeImage";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      private function _SpecialistSlotItemrenderer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
                  _loc1_.width = 25;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.height = 25;
                     if(_loc2_)
                     {
                     }
                     addr91:
                     _loc1_.document = this;
                  }
                  §§goto(addr94);
               }
               §§goto(addr81);
            }
         }
         _loc1_.mxmlContent = [this._SpecialistSlotItemrenderer_DynamicImageButton1_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            addr81:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr91);
               }
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      private function _SpecialistSlotItemrenderer_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.styleName = "removeProfessionalButton";
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__removeButton_click);
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.id = "removeButton";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr81:
                     this.removeButton = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"removeButton",this.removeButton);
            }
            §§goto(addr97);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr81);
         }
         addr97:
         return _loc1_;
      }
      
      public function __removeButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleRemoveClick();
         }
      }
      
      public function ___SpecialistSlotItemrenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleClick();
         }
      }
      
      public function ___SpecialistSlotItemrenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get assignButton() : MultistateButton
      {
         return this._1474880769assignButton;
      }
      
      public function set assignButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1474880769assignButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1474880769assignButton = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"assignButton",_loc2_,param1));
         addr63:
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1060367224badgeImage = param1;
                  if(_loc4_ || Boolean(param1))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get emptySlot() : Group
      {
         return this._1420004117emptySlot;
      }
      
      public function set emptySlot(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1420004117emptySlot;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1420004117emptySlot = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emptySlot",_loc2_,param1));
                        }
                     }
                  }
               }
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._76117376filledSlot;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"filledSlot",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._76117376filledSlot = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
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
               if(!_loc4_)
               {
                  this._1844466615nameDisplay = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameDisplay",_loc2_,param1));
         addr50:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"profImage",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1034926718profImage = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get removeButton() : DynamicImageButton
      {
         return this._1339123498removeButton;
      }
      
      public function set removeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1339123498removeButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1339123498removeButton = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"removeButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get requiredLabel() : LocaLabel
      {
         return this._1042337429requiredLabel;
      }
      
      public function set requiredLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1042337429requiredLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"requiredLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr78);
         }
         this._1042337429requiredLabel = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr59);
         }
         addr78:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._339532710serviceImage = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"serviceImage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
   }
}

