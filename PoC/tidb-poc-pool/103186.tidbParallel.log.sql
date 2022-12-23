select  
  case when EXISTS (
      select  
          ref_1.student_id3 as c0, 
          case when ref_0.xxxxxxxx XOR
-- 1292072293
 ref_3.xxxxxxxx then ref_1.student_id else ref_1.student_id end
             as c1, 
          ref_1.student_id3 as c2, 
          ref_2.ttt as c3, 
          ref_0.student_id4 as c4, 
          ref_1.student_id as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_2.student_id4 as c7, 
          ref_3.student_id4 as c8
        from 
          students as ref_1
                inner join students3 as ref_2
                on ((1=1))
              inner join students3 as ref_3
              on (((EXISTS (
                      select  
                          ref_3.xxxxxxxx as c0, 
                          43 as c1, 
                          ref_2.student_id4 as c2, 
                          ref_3.xxxxxxxx as c3, 
                          ref_2.ttt as c4, 
                          ref_1.student_id as c5
                        from 
                          students as ref_4
                        where (1<>1))) 
                    or (ref_2.xxxxxxxx <
-- 229713172
 null)) 
                  and (ref_3.xxxxxxxx &&
-- 1469669516
 ref_0.ttt))
            inner join students as ref_5
            on (ref_1.student_id3 /
-- 1108400044
 ref_3.student_id4)
        where ((1=1)) 
          or (ref_3.ttt OR
-- 955982431
 ref_3.ttt)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_0.xxxxxxxx as c2
from 
  students3 as ref_0
where EXISTS (
  select  
      subq_1.c2 as c0, 
      coalesce(ref_8.student_id4,
        subq_1.c0) as c1, 
      ref_0.student_id4 as c2, 
      subq_0.c1 as c3, 
      ref_8.student_id4 as c4, 
      ref_0.ttt as c5, 
      (select student_id from students)
         as c6, 
      (select student_id3 from students)
         as c7, 
      ref_9.ttt as c8, 
      ref_0.xxxxxxxx as c9, 
      ADDDATE
-- 1883307750
(
        case when (1<>1) then subq_0.c2 else subq_0.c2 end
          ,
        subq_1.c3) as c10
    from 
      (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.ttt as c1, 
              ref_6.ttt as c2, 
              ref_6.ttt as c3
            from 
              students3 as ref_6
            where ref_0.ttt !=
-- 1828209943
 ref_0.ttt) as subq_0
        right join (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_7.student_id4 as c3, 
                ref_7.xxxxxxxx as c4, 
                ref_7.student_id4 as c5, 
                ref_7.ttt as c6, 
                ref_7.xxxxxxxx as c7
              from 
                students3 as ref_7
              where ref_7.student_id4 >=
-- 1597229291
 ref_0.student_id4) as subq_1
          inner join students3 as ref_8
            left join students3 as ref_9
            on (ref_9.xxxxxxxx !=
-- 348132501
 ref_0.ttt)
          on (ref_0.ttt <>
-- 207805037
 ref_8.student_id4)
        on (subq_1.c4 LIKE
-- 1062158823
 subq_0.c2)
    where (subq_0.c2 &
-- 84938416
 (select student_id4 from students3)
          ) 
      or ((ref_9.xxxxxxxx /
-- 670406819
 subq_1.c2) 
        and (subq_0.c0 &&
-- 1904800816
 VALUES
-- 1004152226
(
            ref_9.ttt))))