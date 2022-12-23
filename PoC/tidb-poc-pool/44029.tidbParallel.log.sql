select  
  subq_0.c0 as c0, 
  WEEK
-- 274000323
(
    subq_0.c0,
    subq_0.c0) as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  coalesce((select student_id2 from students)
      ,
    subq_0.c1) as c6, 
  case when subq_0.c0 AND
-- 559301039
 (select ttt from students3)
         then case when subq_0.c1 /
-- 2103318776
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       else case when subq_0.c1 /
-- 2103318776
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       end
     as c7, 
  subq_0.c1 as c8, 
  case when (case when subq_0.c0 is NULL then subq_0.c1 else subq_0.c1 end
           is NULL) 
      or (((select ttt from students3)
             &&
-- 959997301
 subq_0.c1) 
        or (((subq_0.c1 !=
-- 35005211
 subq_0.c0) 
            and (subq_0.c1 is NULL)) 
          and (subq_0.c1 >=
-- 1329132133
 subq_0.c1))) then subq_0.c1 else subq_0.c1 end
     as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c1 as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  AES_DECRYPT
-- 1487053959
(
    case when subq_0.c1 is NULL then null else null end
      ,
    null) as c18
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_5.student_id2 as c1
      from 
        students3 as ref_0
              inner join students as ref_1
                right join students as ref_2
                on (null <>
-- 1850952926
 null)
              on (26 XOR
-- 1675518157
 ref_0.xxxxxxxx)
            left join students3 as ref_3
            on (ref_2.student_id ||
-- 1646478179
 ref_3.ttt)
          left join students3 as ref_4
            right join students as ref_5
            on ((ref_5.student_id <
-- 1012502954
 ref_4.ttt) 
                or (ref_4.xxxxxxxx =
-- 1896306640
 (select xxxxxxxx from students3)
                    ))
          on (ref_3.student_id4 = ref_5.student_id )
      where ((select student_id4 from students3)
             /
-- 1789366143
 VALUES
-- 1851329519
(
            ref_4.ttt)) 
        or ((ref_4.xxxxxxxx MOD
-- 1874799051
 ref_4.xxxxxxxx) 
          or (ref_4.xxxxxxxx >=
-- 767066249
 ref_1.student_id))) as subq_0
where (select ttt from students3)
     LIKE
-- 1328104339
 case when CHAR
-- 1369893141
(
        RIGHT
-- 1054930039
(
          coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          null)) AND
-- 1679895436
 subq_0.c0 then case when ((subq_0.c1 ^
-- 1905241081
 subq_0.c0) 
          and (null LIKE
-- 328298285
 subq_0.c0)) 
        and (CONCAT_WS
-- 1131352346
(
            (select ttt from students3)
              ,
            null) /
-- 1476153275
 subq_0.c1) then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when ((subq_0.c1 ^
-- 1905241081
 subq_0.c0) 
          and (null LIKE
-- 328298285
 subq_0.c0)) 
        and (CONCAT_WS
-- 1131352346
(
            (select ttt from students3)
              ,
            null) /
-- 1476153275
 subq_0.c1) then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    