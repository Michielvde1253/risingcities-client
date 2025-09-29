package net.bigpoint.cityrama.model.server.vo.server.player
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestBookDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestBookMangerDTO;
   
   public class QuestBookManagerVo implements IQuestBookMangerDTO
   {
      private var _questBookTutorial:QuestBookServerDTO;
      
      private var _questBookSocial:QuestBookServerDTO;
      
      private var _questBookList:Vector.<IQuestBookDTO>;
      
      private var _questBookEvents:QuestBookServerDTO;
      
      public function QuestBookManagerVo(param1:Object)
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:QuestBookServerDTO = null;
         if(!_loc8_)
         {
            super();
            if(_loc8_ && Boolean(this))
            {
            }
            §§goto(addr36);
         }
         this._questBookList = new Vector.<IQuestBookDTO>();
         addr36:
         for each(_loc2_ in param1.qb)
         {
            _loc3_ = new QuestBookServerDTO(_loc2_);
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               this._questBookList.push(_loc3_);
               if(!_loc8_)
               {
                  var _loc6_:* = _loc3_.type;
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§push(QuestSystemTypeConstants.SOCIAL);
                     if(!_loc8_)
                     {
                        §§push(_loc6_);
                        if(!_loc8_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc8_ && Boolean(this))
                              {
                              }
                              addr185:
                              switch(§§pop())
                              {
                                 case 0:
                                    this._questBookSocial = _loc3_;
                                    if(_loc8_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                    continue;
                                 case 1:
                                    this._questBookTutorial = _loc3_;
                                    if(_loc8_)
                                    {
                                       break;
                                    }
                                    continue;
                                 case 2:
                                    this._questBookEvents = _loc3_;
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       break;
                                    }
                                    continue;
                                 default:
                                    continue;
                              }
                           }
                           else
                           {
                              §§push(QuestSystemTypeConstants.TUTORIAL);
                              if(_loc8_ && Boolean(_loc3_))
                              {
                              }
                              addr175:
                              §§push(_loc6_);
                           }
                           addr177:
                           §§push(2);
                           if(_loc7_)
                           {
                              addr180:
                           }
                           §§goto(addr185);
                        }
                        addr176:
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr177);
                        }
                        else
                        {
                           §§push(3);
                        }
                        §§goto(addr185);
                     }
                     §§push(_loc6_);
                     if(!_loc8_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              §§push(1);
                              if(!_loc7_)
                              {
                                 §§goto(addr180);
                              }
                              else
                              {
                                 addr172:
                              }
                           }
                           §§goto(addr185);
                        }
                        else
                        {
                           §§goto(addr175);
                           §§push(QuestSystemTypeConstants.EVENT);
                        }
                        §§goto(addr177);
                     }
                     §§goto(addr176);
                  }
                  §§push(0);
                  if(!(_loc7_ || Boolean(_loc3_)))
                  {
                     §§goto(addr172);
                  }
                  §§goto(addr185);
               }
            }
         }
      }
      
      public function set questBookSocial(param1:QuestBookServerDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._questBookSocial = param1;
         }
      }
      
      public function get questBookList() : Vector.<IQuestBookDTO>
      {
         return this._questBookList;
      }
      
      public function get questBookTutorial() : QuestBookServerDTO
      {
         return this._questBookTutorial;
      }
      
      public function get questBookSocial() : QuestBookServerDTO
      {
         return this._questBookSocial;
      }
   }
}

