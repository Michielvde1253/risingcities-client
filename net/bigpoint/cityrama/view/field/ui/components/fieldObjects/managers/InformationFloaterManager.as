package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.floater.FloaterVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFloaterObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloaterManager;
   import org.puremvc.as3.patterns.observer.Notifier;
   
   public class InformationFloaterManager extends Notifier implements IInformationFloaterManager
   {
      public static const EMPTY_RESOURCE_AMOUNT:Number = 0.1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         EMPTY_RESOURCE_AMOUNT = 0.1;
      }
      
      private var _optionsGlobalVars:OptionsGlobalVariables;
      
      private var _floaterObjectVo:IFloaterObjectVo;
      
      private var _container:Sprite;
      
      private var _billboardContainer:SmartObjectContainer;
      
      private var _information:Vector.<FloaterVo>;
      
      private var _addVector:Vector.<FloaterVo>;
      
      private var _subtractVector:Vector.<FloaterVo>;
      
      private var _destruction:Boolean;
      
      private var _isDirty:Boolean;
      
      private var _containerHeight:Number;
      
      public function InformationFloaterManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         this._optionsGlobalVars = OptionsGlobalVariables.getInstance();
         addr28:
      }
      
      public function prepareInformationFloaterManager(param1:IFloaterObjectVo, param2:SmartObjectContainer) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            this._floaterObjectVo = param1;
            if(!(_loc3_ && _loc3_))
            {
               this._billboardContainer = param2;
               if(_loc4_)
               {
                  this._container = new Sprite();
                  if(_loc4_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr74);
            }
            §§push(this._billboardContainer);
            if(_loc4_)
            {
               if(§§pop() == null)
               {
                  if(_loc4_ || Boolean(param2))
                  {
                     addr74:
                     this._billboardContainer = new SmartObjectContainer();
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr87);
         }
         addr87:
         §§pop().addEventListener(SmartObjectContainer.INVALIDATED,this.changeFloaterHeight);
         if(!_loc3_)
         {
            §§goto(addr94);
         }
         addr94:
         this.changeFloaterHeight(null);
         this._billboardContainer;
      }
      
      private function changeFloaterHeight(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this._floaterObjectVo);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() is BillboardObjectVo);
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        this._containerHeight = this._billboardContainer.height * -0.5;
                        if(_loc2_ && _loc3_)
                        {
                           addr88:
                           this._containerHeight = -20;
                        }
                     }
                  }
                  else
                  {
                     §§push(this._floaterObjectVo);
                  }
               }
               addr80:
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§goto(addr88);
                  }
               }
            }
            §§goto(addr80);
            §§push(§§pop() is PlaneObjectVo);
         }
      }
      
      public function invalidateInformationFloaterManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || param1)
         {
            this.nullCheck("InformationFloaterManager, prepare before invalidate!");
            if(_loc2_)
            {
               if(this._optionsGlobalVars.showFloater)
               {
                  if(_loc3_)
                  {
                  }
                  addr56:
                  this.changeFloaterHeight(null);
                  if(_loc2_)
                  {
                     addr61:
                     this.checkObjectVo();
                  }
               }
               §§goto(addr63);
            }
         }
         this._destruction = param1;
         if(!_loc3_)
         {
            if(this._containerHeight == 0)
            {
               if(_loc2_)
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr61);
         }
         addr63:
      }
      
      private function checkObjectVo() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:FloaterVo = null;
         if(!(_loc4_ && _loc3_))
         {
            this._addVector = new Vector.<FloaterVo>();
            if(_loc3_)
            {
               this._subtractVector = new Vector.<FloaterVo>();
               if(_loc3_)
               {
                  this._information = new Vector.<FloaterVo>();
                  if(_loc3_)
                  {
                     §§push(this._floaterObjectVo);
                     if(!_loc4_)
                     {
                        if(§§pop().informationFloaterPhase != null)
                        {
                           if(_loc4_ && Boolean(_loc1_))
                           {
                           }
                        }
                        else
                        {
                           §§push(this._floaterObjectVo);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                           addr123:
                           §§push(§§pop().informationFloaterCustomText == null);
                           if(_loc3_)
                           {
                              addr128:
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(!(_loc4_ && _loc3_))
                              {
                                 addr137:
                                 this._isDirty = true;
                                 if(_loc3_)
                                 {
                                 }
                                 _loc2_ = new FloaterVo(_loc1_);
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    this._information.push(_loc2_);
                                    if(!_loc4_)
                                    {
                                       this.finalize();
                                       if(_loc4_ && _loc3_)
                                       {
                                       }
                                    }
                                    this._floaterObjectVo.informationFloaterCustomText = "";
                                 }
                              }
                           }
                        }
                        §§goto(addr197);
                     }
                     §§push(§§pop().informationFloaterCustomText);
                     if(_loc3_ || _loc3_)
                     {
                        §§push(§§pop() == "");
                        if(_loc3_)
                        {
                           §§push(!§§pop());
                           if(!_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop();
                                    if(_loc3_)
                                    {
                                       §§goto(addr123);
                                       §§push(this._floaterObjectVo);
                                    }
                                    §§goto(addr137);
                                 }
                              }
                           }
                           §§goto(addr128);
                        }
                     }
                     §§goto(addr123);
                  }
               }
               addr142:
               §§push("<br><FONT Face=\'Arial Black\' Size=\'13\' Color=\'#ffffff\'>");
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§push(§§pop() + this._floaterObjectVo.informationFloaterCustomText);
                  if(!_loc4_)
                  {
                     §§push(§§pop() + "</FONT>");
                  }
               }
               _loc1_ = §§pop();
               §§goto(addr137);
            }
            this._isDirty = true;
            if(!_loc4_)
            {
               this.prepareText();
               if(_loc4_)
               {
                  §§goto(addr142);
               }
            }
            else
            {
               §§goto(addr137);
            }
            §§goto(addr137);
         }
         this.finalize();
         if(!_loc3_)
         {
            §§goto(addr137);
         }
         addr197:
      }
      
      private function finalize() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:FloaterVo = null;
         var _loc2_:FloaterVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._subtractVector;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(!_loc6_)
            {
               if(§§pop())
               {
                  _loc1_ = §§nextvalue(_loc3_,_loc4_);
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     this._information.push(_loc1_);
                  }
                  continue;
               }
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc3_ = 0;
                        if(_loc6_)
                        {
                        }
                        addr106:
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr126);
                     }
                     this._isDirty = false;
                     if(!_loc6_)
                     {
                        §§goto(addr126);
                     }
                     addr126:
                     sendNotification(ApplicationNotificationConstants.SHOW_INFO_FLOATER,{
                        "info":this._information,
                        "obj":this._floaterObjectVo,
                        "container":this._container,
                        "height":this._containerHeight
                     });
                     return;
                  }
                  _loc4_ = this._addVector;
                  while(true)
                  {
                     §§push(§§hasnext(_loc4_,_loc3_));
                     break loop0;
                  }
               }
               §§goto(addr106);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc2_ = §§nextvalue(_loc3_,_loc4_);
               if(_loc5_ || Boolean(this))
               {
                  this._information.push(_loc2_);
               }
               continue;
            }
            §§goto(addr105);
         }
      }
      
      private function addAmountSignAndSortToVector(param1:String, param2:Boolean, param3:String = "#ffffff", param4:uint = 1854546) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc5_:* = "";
         if(!(_loc7_ && Boolean(param3)))
         {
            if(param2)
            {
               if(_loc6_ || Boolean(this))
               {
                  §§push("<FONT Face=\'Arial Black\' Size=\'18\' Color=\'");
                  if(!_loc7_)
                  {
                     addr63:
                     §§push(param3);
                     if(_loc6_)
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc7_ && Boolean(this))
                        {
                        }
                        addr61:
                        §§push(param1);
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc6_ || param2)
                     {
                        _loc5_ = §§pop();
                        if(!(_loc7_ && param2))
                        {
                           this._addVector.push(new FloaterVo(_loc5_,param4));
                           if(_loc7_ && Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           addr113:
                           this._subtractVector.push(new FloaterVo(_loc5_,param4));
                        }
                     }
                     else
                     {
                        addr109:
                        §§push(§§pop());
                     }
                  }
                  §§push(§§pop() + "\'>+</FONT>");
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr63);
               }
            }
            else
            {
               §§push(param1);
               if(_loc6_ || Boolean(param1))
               {
                  §§goto(addr109);
               }
            }
            _loc5_ = §§pop();
            if(!_loc7_)
            {
               §§goto(addr113);
            }
         }
      }
      
      private function prepareText() : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 4142
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      private function nullCheck(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._floaterObjectVo == null)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            return;
         }
         throw new RamaCityError(param1);
      }
   }
}

