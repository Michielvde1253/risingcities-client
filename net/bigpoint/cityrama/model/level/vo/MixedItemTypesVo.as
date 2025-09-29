package net.bigpoint.cityrama.model.level.vo
{
   import net.bigpoint.cityrama.model.server.vo.server.ConfigAssistDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   
   public class MixedItemTypesVo
   {
      public static const PLAYFIELDITEM:String = "PLAYFIELDITEM";
      
      public static const IMPROVEMENT:String = "IMPROVEMENT";
      
      public static const RESOURCE:String = "RESOURCE";
      
      public static const ASSIST:String = "ASSIST";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         PLAYFIELDITEM = "PLAYFIELDITEM";
         if(_loc1_ && MixedItemTypesVo)
         {
         }
         addr60:
         ASSIST = "ASSIST";
         §§goto(addr63);
      }
      
      public static const GOOD:String = "GOOD";
      
      if(_loc2_)
      {
         IMPROVEMENT = "IMPROVEMENT";
         if(!_loc1_)
         {
            RESOURCE = "RESOURCE";
            if(_loc1_)
            {
            }
            addr63:
            return;
         }
      }
      §§goto(addr60);
      
      private var _configItem:ConfigPlayfieldItemDTO;
      
      private var _configGood:ConfigGoodDTO;
      
      private var _configImprovement:ConfigImprovementDTO;
      
      private var _configResource:ConfigResourceDTO;
      
      private var _configAssist:ConfigAssistDTO;
      
      private var _type:String;
      
      private var _itemType:int = -1;
      
      private var _gfxId:Number;
      
      private var _localeId:String;
      
      private var _specialHighlighting:Boolean;
      
      private var _amount:Number = 0;
      
      private var _unlocked:Boolean;
      
      private var _advisorGroup:String;
      
      public function MixedItemTypesVo(param1:* = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               §§push(param1 is ConfigPlayfieldItemDTO);
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this._configItem = param1 as ConfigPlayfieldItemDTO;
                        if(!_loc3_)
                        {
                           this._gfxId = this._configItem.gfxId;
                           if(_loc2_ || param1)
                           {
                              this._localeId = this._configItem.localeId as String;
                              if(_loc2_ || Boolean(this))
                              {
                                 this._type = PLAYFIELDITEM;
                                 if(!_loc3_)
                                 {
                                    this._specialHighlighting = this._configItem.specialHighlighting;
                                    if(!(_loc2_ || _loc3_))
                                    {
                                       addr266:
                                       this._type = ASSIST;
                                    }
                                 }
                              }
                           }
                           else
                           {
                              addr196:
                              this._type = IMPROVEMENT;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr161:
                     }
                     else
                     {
                        addr106:
                        this._configGood = param1 as ConfigGoodDTO;
                        if(!(_loc3_ && param1))
                        {
                           this._gfxId = this._configGood.gfxId;
                           if(_loc2_ || _loc2_)
                           {
                              this._localeId = this._configGood.localeId as String;
                              if(_loc2_ || param1)
                              {
                                 this._type = GOOD;
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr161);
                                 }
                              }
                           }
                           else
                           {
                              addr189:
                              this._localeId = this._configImprovement.locaId;
                              if(_loc2_)
                              {
                                 §§goto(addr196);
                              }
                              else
                              {
                                 §§goto(addr266);
                              }
                           }
                        }
                     }
                  }
                  else
                  {
                     §§push(param1 is ConfigGoodDTO);
                     if(!(_loc3_ && param1))
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§goto(addr106);
                           }
                           addr232:
                           this._type = RESOURCE;
                           if(_loc2_ || _loc3_)
                           {
                              addr249:
                           }
                        }
                        else
                        {
                           §§push(param1 is ConfigImprovementDTO);
                           if(_loc2_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                    this._configImprovement = param1 as ConfigImprovementDTO;
                                    if(_loc2_)
                                    {
                                       this._gfxId = this._configImprovement.gfxId;
                                       if(!_loc3_)
                                       {
                                          §§goto(addr189);
                                       }
                                    }
                                 }
                                 §§goto(addr196);
                              }
                              else
                              {
                                 §§push(param1 is ConfigResourceDTO);
                                 if(_loc2_ || _loc3_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(param1 is ConfigAssistDTO);
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr269);
               }
               if(§§pop())
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr266);
               }
               §§goto(addr269);
            }
            this._configAssist = param1;
            if(_loc2_)
            {
               §§goto(addr266);
            }
            addr269:
            return;
         }
         this._configResource = param1 as ConfigResourceDTO;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr232);
         }
         §§goto(addr249);
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get gfxId() : Number
      {
         return this._gfxId;
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function set type(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._type = param1;
         }
      }
      
      public function set gfxId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._gfxId = param1;
         }
      }
      
      public function set localeId(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._localeId = param1;
         }
      }
      
      public function get specialHighlighting() : Boolean
      {
         return this._specialHighlighting;
      }
      
      public function set specialHighlighting(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._specialHighlighting = param1;
         }
      }
      
      public function get configItem() : ConfigPlayfieldItemDTO
      {
         return this._configItem;
      }
      
      public function get configGood() : ConfigGoodDTO
      {
         return this._configGood;
      }
      
      public function get amount() : Number
      {
         return this._amount;
      }
      
      public function set amount(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._amount = param1;
         }
      }
      
      public function get unlocked() : Boolean
      {
         return this._unlocked;
      }
      
      public function set unlocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._unlocked = param1;
         }
      }
      
      public function get configImprovement() : ConfigImprovementDTO
      {
         return this._configImprovement;
      }
      
      public function get configResource() : ConfigResourceDTO
      {
         return this._configResource;
      }
      
      public function get configAssist() : ConfigAssistDTO
      {
         return this._configAssist;
      }
   }
}

