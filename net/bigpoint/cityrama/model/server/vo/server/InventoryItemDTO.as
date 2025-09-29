package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   
   public class InventoryItemDTO
   {
      private var _id:Number;
      
      private var _buildingDTO:BuildingDTO;
      
      private var _decorationVo:DecorationVo;
      
      private var _improvementDTO:ImprovementDTO;
      
      private var _goodDTO:GoodDTO;
      
      private var _permissionDTO:PlayfieldItemPermissionDTO;
      
      private var _shouldBeRemoved:Boolean;
      
      private var _amount:Number;
      
      public function InventoryItemDTO(param1:Object, param2:ConfigPlayfieldItemDTO = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super();
            if(_loc3_ || Boolean(param2))
            {
               this._id = param1.bid;
               if(_loc3_)
               {
                  if(param1.b)
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(!param2)
                        {
                           throw new ArgumentError("No Config for BuildingDTO!");
                        }
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                        addr140:
                        if(param1.g)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              this._goodDTO = ConfigFactory.buildGoodDTO(param1.g);
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                        }
                        if(param1.p)
                        {
                           if(_loc4_ && _loc3_)
                           {
                           }
                        }
                     }
                     this._permissionDTO = ConfigFactory.buildPermissionDTO(param1.p);
                     if(_loc3_)
                     {
                     }
                     addr199:
                     this._amount = param1.a;
                     §§goto(addr203);
                  }
                  addr80:
                  if(param1.d)
                  {
                     if(_loc3_)
                     {
                        if(!param2)
                        {
                           throw new ArgumentError("No Config for DecorationVo!");
                        }
                        if(_loc3_)
                        {
                        }
                        §§goto(addr140);
                     }
                     §§goto(addr127);
                  }
                  if(param1.imp)
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        addr127:
                        this._improvementDTO = new ImprovementDTO(param1.imp);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr140);
                        }
                        addr203:
                        return;
                     }
                  }
                  §§goto(addr140);
               }
               this._shouldBeRemoved = param1.del;
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr199);
            }
            this._buildingDTO = new BuildingDTO(param1.b,param2);
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr80);
            }
         }
         this._decorationVo = new DecorationVo(param1.d,param2);
         if(!_loc4_)
         {
            §§goto(addr80);
         }
         §§goto(addr199);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get buildingDTO() : BuildingDTO
      {
         return this._buildingDTO;
      }
      
      public function get decorationVo() : DecorationVo
      {
         return this._decorationVo;
      }
      
      public function get improvementDTO() : ImprovementDTO
      {
         return this._improvementDTO;
      }
      
      public function get goodDTO() : GoodDTO
      {
         return this._goodDTO;
      }
      
      public function get permissionDTO() : PlayfieldItemPermissionDTO
      {
         return this._permissionDTO;
      }
      
      public function get amount() : Number
      {
         return this._amount;
      }
      
      public function get shouldBeRemoved() : Boolean
      {
         return this._shouldBeRemoved;
      }
      
      public function get itemId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.buildingDTO);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this.buildingDTO);
                  }
                  else
                  {
                     addr144:
                     §§push(this.permissionDTO);
                     if(!_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        return -1;
                     }
                     §§goto(addr154);
                  }
               }
               else
               {
                  §§push(this.decorationVo);
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§push(this.decorationVo);
                        }
                     }
                     §§push(this.goodDTO);
                     if(_loc1_ || _loc1_)
                     {
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§push(this.goodDTO);
                           }
                           §§goto(addr154);
                        }
                        §§push(this.improvementDTO);
                        if(_loc1_ || _loc2_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(this.improvementDTO);
                              }
                              addr154:
                              return §§pop().permissionConfigId;
                           }
                           §§goto(addr144);
                        }
                        §§push(§§pop().configId);
                        if(!(_loc1_ || _loc1_))
                        {
                           §§goto(addr144);
                        }
                     }
                     §§push(§§pop().configId);
                     if(_loc1_)
                     {
                        return §§pop();
                     }
                     §§goto(addr144);
                  }
                  §§push(§§pop().id);
                  if(_loc1_ || _loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr136);
            }
            §§push(§§pop().id);
            if(_loc1_)
            {
               return §§pop();
            }
            addr136:
            return §§pop();
         }
         §§goto(addr144);
         §§push(this.permissionDTO);
      }
   }
}

