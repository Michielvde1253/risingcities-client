package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.model.residentialBook.vo.ImprovementSlotComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementSlotActiveSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementSlotExpiredSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementSlotFreeSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementSlotLockedSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementSlotPreviewSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.supportClasses.ButtonBase;
   
   public class ImprovementSlotComponent extends ButtonBase
   {
      public static const STATE_SLOT_LOCKED:String = "STATE_SLOT_LOCKED";
      
      public static const STATE_SLOT_FREE:String = "STATE_SLOT_FREE";
      
      public static const STATE_SLOT_EXPIRED:String = "STATE_SLOT_EXPIRED";
      
      public static const STATE_SLOT_PREVIEW:String = "STATE_SLOT_PREVIEW";
      
      public static const SLOT_CLICKED:String = "SLOT_CLICKED";
      
      public static const SLOT_OVER:String = "SLOT_OVER";
      
      public static const SLOT_OUT:String = "SLOT_OUT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         STATE_SLOT_LOCKED = "STATE_SLOT_LOCKED";
         if(_loc2_ || ImprovementSlotComponent)
         {
            STATE_SLOT_FREE = "STATE_SLOT_FREE";
            if(_loc1_)
            {
            }
            §§goto(addr100);
         }
         addr83:
         SLOT_OUT = "SLOT_OUT";
         if(_loc2_ || _loc1_)
         {
         }
         §§goto(addr100);
      }
      
      public static const STATE_SLOT_ACTIVE:String = "STATE_SLOT_ACTIVE";
      
      if(!_loc1_)
      {
         STATE_SLOT_EXPIRED = "STATE_SLOT_EXPIRED";
         if(!(_loc1_ && _loc2_))
         {
            STATE_SLOT_PREVIEW = "STATE_SLOT_PREVIEW";
            if(!(_loc1_ && _loc2_))
            {
               SLOT_CLICKED = "SLOT_CLICKED";
               if(!_loc1_)
               {
                  SLOT_OVER = "SLOT_OVER";
                  if(_loc1_ && ImprovementSlotComponent)
                  {
                  }
               }
            }
            §§goto(addr100);
         }
         addr100:
         _skinParts = {
            "improBg":false,
            "infoIcon":false,
            "progressBarGroup":false,
            "slimProgressBar":false,
            "iconDisplay":false,
            "improvementGfx":false,
            "improBadge":false,
            "slotTextLabel":false,
            "labelDisplay":false,
            "unlimitedGroup":false
         };
         return;
      }
      §§goto(addr83);
      
      private var _highlight:Boolean;
      
      public var slotTextLabel:LocaLabel;
      
      public var infoIcon:BriskImageDynaLib;
      
      public var improBg:BriskImageDynaLib;
      
      public var improvementGfx:BriskImageDynaLib;
      
      public var improBadge:BriskImageDynaLib;
      
      public var slimProgressBar:SlimProgressBarTimer;
      
      public var progressBarGroup:Group;
      
      public var unlimitedGroup:Group;
      
      private var _data:ImprovementSlotComponentVo;
      
      private var _isDirty:Boolean;
      
      public function ImprovementSlotComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.commitProperties();
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§push(Boolean(this._data));
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                        addr77:
                        this.removeEventListener(MouseEvent.MOUSE_OVER,this.handleSlotOver);
                        if(_loc2_)
                        {
                        }
                        addr93:
                        this.addListener();
                        §§push(this._data);
                        loop0:
                        while(true)
                        {
                           var _loc1_:* = §§pop().currentState;
                           if(_loc2_)
                           {
                              §§push(STATE_SLOT_LOCKED);
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(_loc1_);
                                 if(_loc2_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§push(0);
                                          if(!(_loc2_ || _loc2_))
                                          {
                                             addr350:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(STATE_SLOT_PREVIEW);
                                       if(_loc2_)
                                       {
                                          §§push(_loc1_);
                                          if(!_loc3_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc2_)
                                                {
                                                   §§push(1);
                                                   if(_loc2_ || Boolean(_loc1_))
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   addr302:
                                                   §§push(2);
                                                   if(_loc3_ && Boolean(_loc1_))
                                                   {
                                                      §§goto(addr350);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(STATE_SLOT_ACTIVE);
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                                addr345:
                                                §§push(_loc1_);
                                             }
                                          }
                                          addr346:
                                          if(§§pop() === §§pop())
                                          {
                                             addr347:
                                             §§push(4);
                                             if(_loc2_)
                                             {
                                                §§goto(addr350);
                                             }
                                          }
                                          else
                                          {
                                             §§push(5);
                                          }
                                       }
                                       §§push(_loc1_);
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr346);
                                    }
                                    addr362:
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(this.slotTextLabel);
                                          if(_loc2_)
                                          {
                                             addr122:
                                             if(§§pop())
                                             {
                                                if(_loc2_ || Boolean(_loc1_))
                                                {
                                                   §§push(this.slotTextLabel);
                                                }
                                                break;
                                             }
                                             this.removeEventListener(MouseEvent.CLICK,this.handleSlotClicked);
                                             if(_loc2_)
                                             {
                                                break;
                                             }
                                             addr165:
                                             §§push(this.slimProgressBar);
                                             if(_loc2_)
                                             {
                                                §§push(§§pop());
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                   addr209:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_)
                                                      {
                                                         addr212:
                                                         §§push(this.slimProgressBar);
                                                      }
                                                   }
                                                   break;
                                                }
                                                §§pop();
                                                if(!(_loc3_ && Boolean(_loc1_)))
                                                {
                                                   §§push(this._data);
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§push(Boolean(§§pop().progressVo));
                                                      if(!_loc3_)
                                                      {
                                                         §§goto(addr209);
                                                      }
                                                      addr368:
                                                      if(§§pop())
                                                      {
                                                         if(_loc2_)
                                                         {
                                                            addr371:
                                                            if(skin.currentState != "highlightOver")
                                                            {
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  skin.setCurrentState("highlight");
                                                               }
                                                            }
                                                         }
                                                      }
                                                      break loop0;
                                                   }
                                                   continue;
                                                }
                                                §§goto(addr209);
                                             }
                                             §§pop().data = this._data.progressVo;
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§goto(addr209);
                                             }
                                             §§goto(addr371);
                                          }
                                          §§pop().text = this._data.slotText;
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§goto(addr122);
                                          }
                                          else
                                          {
                                             addr156:
                                             this.setProgressVisibility();
                                             if(_loc2_ || Boolean(this))
                                             {
                                                §§goto(addr165);
                                             }
                                          }
                                          §§goto(addr371);
                                       case 1:
                                          this.setImprovementData();
                                          if(_loc2_)
                                          {
                                             this.setProgressVisibility();
                                             if(_loc2_ || Boolean(_loc1_))
                                             {
                                                break;
                                             }
                                             §§goto(addr212);
                                          }
                                          §§goto(addr371);
                                       case 2:
                                          this.setImprovementData();
                                          if(!(_loc3_ && Boolean(_loc1_)))
                                          {
                                             §§goto(addr156);
                                          }
                                          §§goto(addr212);
                                       case 3:
                                          this.setImprovementData();
                                          if(!_loc3_)
                                          {
                                             break;
                                          }
                                          break loop0;
                                       case 4:
                                    }
                                    §§goto(addr368);
                                    §§push(this.highlight);
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       §§goto(addr302);
                                    }
                                    §§goto(addr362);
                                 }
                                 else
                                 {
                                    §§push(STATE_SLOT_EXPIRED);
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    §§goto(addr345);
                                 }
                              }
                              §§push(_loc1_);
                              if(_loc2_ || _loc2_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr362);
                                 }
                                 else
                                 {
                                    §§goto(addr345);
                                    §§push(STATE_SLOT_FREE);
                                 }
                                 §§goto(addr347);
                              }
                              §§goto(addr346);
                           }
                           §§push(3);
                           if(_loc3_ && _loc2_)
                           {
                           }
                           §§goto(addr362);
                        }
                        return;
                        addr95:
                     }
                  }
                  addr56:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        this._isDirty = false;
                        if(!_loc3_)
                        {
                           this.removeEventListener(MouseEvent.CLICK,this.handleSlotClicked);
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr77);
                     }
                     §§goto(addr93);
                  }
                  §§goto(addr77);
               }
               addr55:
               §§goto(addr56);
               §§push(§§pop());
            }
            this.removeEventListener(MouseEvent.MOUSE_OUT,this.handleSlotOut);
            if(!_loc3_)
            {
               §§goto(addr77);
            }
            §§goto(addr95);
         }
         §§push(this._isDirty);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr55);
         }
         §§goto(addr56);
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.addEventListener(MouseEvent.CLICK,this.handleSlotClicked);
            if(_loc2_)
            {
               this.addEventListener(MouseEvent.MOUSE_OVER,this.handleSlotOver);
               if(!_loc1_)
               {
                  this.addEventListener(MouseEvent.MOUSE_OUT,this.handleSlotOut);
               }
            }
         }
      }
      
      private function setImprovementData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.improBg);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               addr52:
               §§push(this.improBadge);
               if(_loc1_)
               {
                  §§goto(addr74);
               }
               §§pop().briskDynaVo = this._data.improvementBadgeData;
               if(!_loc2_)
               {
                  addr74:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§push(this.improBadge);
                     }
                  }
                  §§push(this.improvementGfx);
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr97);
                  }
                  §§pop().briskDynaVo = this._data.improvementGfx;
                  addr97:
                  if(§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        addr91:
                        §§push(this.improvementGfx);
                     }
                  }
                  return;
               }
               §§goto(addr91);
            }
            addr34:
            §§pop().briskDynaVo = this._data.improvementBgData;
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr52);
            }
            §§goto(addr91);
         }
         §§goto(addr34);
         §§push(this.improBg);
      }
      
      private function setProgressVisibility() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this.progressBarGroup)
            {
               if(!(_loc3_ && _loc1_))
               {
                  var _loc1_:*;
                  this.progressBarGroup.includeInLayout = _loc1_ = this._data.improvementVo.runtime != -1;
                  this.progressBarGroup.visible = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            if(this.unlimitedGroup)
            {
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr84);
         }
         this.unlimitedGroup.visible = this.unlimitedGroup.includeInLayout = this._data.improvementVo.runtime == -1;
         addr84:
      }
      
      private function handleSlotOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(SLOT_OUT,true));
         }
      }
      
      private function handleSlotOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            dispatchEvent(new Event(SLOT_OVER,true));
         }
      }
      
      private function handleSlotClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(SLOT_CLICKED,true));
         }
      }
      
      public function set data(param1:ImprovementSlotComponentVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
               var _loc2_:* = this._data.currentState;
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(STATE_SLOT_LOCKED);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(_loc2_);
                     if(!_loc4_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              §§push(0);
                              if(_loc4_ && _loc3_)
                              {
                                 addr214:
                              }
                           }
                           else
                           {
                              addr156:
                              §§push(1);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(STATE_SLOT_FREE);
                           if(_loc3_)
                           {
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§goto(addr156);
                                    }
                                 }
                                 else
                                 {
                                    §§push(STATE_SLOT_ACTIVE);
                                    if(_loc3_ || Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              addr189:
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§push(3);
                                    if(!(_loc3_ || Boolean(param1)))
                                    {
                                       §§goto(addr214);
                                    }
                                    else
                                    {
                                       addr207:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(STATE_SLOT_PREVIEW);
                              }
                           }
                           §§push(_loc2_);
                           if(_loc4_)
                           {
                           }
                           addr210:
                           if(§§pop() !== §§pop())
                           {
                              §§push(5);
                           }
                        }
                        addr219:
                        switch(§§pop())
                        {
                           case 0:
                              setStyle("skinClass",ImprovementSlotLockedSkin);
                              if(_loc4_)
                              {
                                 addr73:
                              }
                              addr223:
                              invalidateProperties();
                              break;
                           case 1:
                              setStyle("skinClass",ImprovementSlotFreeSkin);
                              if(_loc4_)
                              {
                                 addr60:
                              }
                              §§goto(addr223);
                           case 2:
                              setStyle("skinClass",ImprovementSlotActiveSkin);
                              if(!_loc4_)
                              {
                                 §§goto(addr60);
                              }
                              else
                              {
                                 §§goto(addr73);
                              }
                           case 3:
                              setStyle("skinClass",ImprovementSlotExpiredSkin);
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 §§goto(addr73);
                              }
                              else
                              {
                                 addr99:
                              }
                              §§goto(addr223);
                           case 4:
                              setStyle("skinClass",ImprovementSlotPreviewSkin);
                              if(_loc4_ && _loc3_)
                              {
                                 §§goto(addr99);
                              }
                              §§goto(addr223);
                           default:
                              setStyle("skinClass",ImprovementSlotFreeSkin);
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr99);
                              }
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(2);
                           if(!_loc3_)
                           {
                              §§goto(addr207);
                           }
                        }
                        §§goto(addr219);
                     }
                     else
                     {
                        §§push(STATE_SLOT_EXPIRED);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                              §§goto(addr189);
                           }
                           §§goto(addr210);
                        }
                     }
                  }
                  §§goto(addr210);
                  §§push(_loc2_);
               }
               §§push(4);
               if(!_loc4_)
               {
                  §§goto(addr214);
               }
               §§goto(addr219);
               addr36:
            }
            return;
         }
         this._isDirty = true;
         §§goto(addr36);
      }
      
      public function set highlight(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._highlight = param1;
            if(!_loc2_)
            {
               if(this._highlight)
               {
                  if(_loc3_ || _loc2_)
                  {
                     skin.setCurrentState("highlight",true);
                     if(_loc2_)
                     {
                     }
                  }
               }
               else
               {
                  skin.setCurrentState("up",true);
               }
            }
            §§goto(addr49);
         }
         addr49:
      }
      
      public function get currentSlotState() : String
      {
         return this._data.currentState;
      }
      
      public function get highlight() : Boolean
      {
         return this._highlight;
      }
      
      public function get data() : ImprovementSlotComponentVo
      {
         return this._data;
      }
   }
}

