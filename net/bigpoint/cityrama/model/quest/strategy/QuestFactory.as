package net.bigpoint.cityrama.model.quest.strategy
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemRewardTypeConstants;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestRewardDTO;
   
   public class QuestFactory
   {
      public function QuestFactory()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public static function getQuestRewardDto(param1:Object) : IQuestRewardDTO
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Vector.<String> = new <String>[QuestSystemRewardTypeConstants.GOOD,QuestSystemRewardTypeConstants.PERMISSION,QuestSystemRewardTypeConstants.RESOURCE,QuestSystemRewardTypeConstants.IMPROVEMENT];
         if(_loc4_)
         {
            §§push(param1.t == null);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc3_ && QuestFactory))
                     {
                        §§pop();
                        if(_loc4_ || _loc3_)
                        {
                           §§push(param1.a == null);
                           if(_loc3_ && QuestFactory)
                           {
                           }
                           §§goto(addr194);
                        }
                        §§goto(addr160);
                     }
                  }
                  §§push(§§pop());
                  if(_loc4_)
                  {
                  }
                  §§goto(addr172);
               }
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                     §§pop();
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                     §§goto(addr141);
                  }
                  §§goto(addr172);
               }
            }
            §§goto(addr112);
         }
         §§push(param1.id == null);
         if(_loc4_)
         {
            addr112:
            if(§§pop())
            {
               if(_loc4_ || Boolean(param1))
               {
                  exit("property is Null");
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        return §§pop();
                     }
                  }
               }
               §§goto(addr208);
            }
            addr141:
            if(_loc2_.indexOf(param1.t) == -1)
            {
               if(_loc4_)
               {
                  exit("type not found");
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr208);
               }
               §§goto(addr190);
            }
            addr160:
            §§push(param1.id < 1);
            if(!(_loc3_ && QuestFactory))
            {
               addr172:
               if(!§§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr180:
                     §§pop();
                     if(!_loc3_)
                     {
                        addr190:
                        §§push(param1.a < 1);
                     }
                     §§goto(addr202);
                  }
               }
            }
            addr194:
            if(§§pop())
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr202:
                  exit("amount or id smaller 1");
                  if(!_loc3_)
                  {
                     addr208:
                     return null;
                  }
               }
            }
            return new QuestRewardDTO(param1);
         }
         §§goto(addr180);
      }
      
      private static function exit(param1:String) : void
      {
      }
   }
}

