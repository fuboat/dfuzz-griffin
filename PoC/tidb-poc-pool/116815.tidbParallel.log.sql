select  
  ref_2.student_id2 as c0
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where (select ttt from students3)
               &
-- 1998898814
 null) as subq_0
      left join students as ref_1
        inner join students as ref_2
            right join students as ref_3
              inner join students as ref_4
              on ((select ttt from students3)
                     XOR
-- 873524566
 (select xxxxxxxx from students3)
                    )
            on ((null <
-- 1351797369
 null) 
                and (((ref_3.student_id2 *
-- 1373226340
 ref_2.student_id3) 
                    or (ref_2.student_id2 <
-- 2086206725
 (select xxxxxxxx from students3)
                        )) 
                  and (EXISTS (
                    select  
                        ref_5.xxxxxxxx as c0
                      from 
                        students3 as ref_5
                      where ((1<>1)) 
                        and (ref_2.student_id %
-- 1973594324
 ref_2.student_id2)))))
          inner join (select  
                ref_6.student_id2 as c0, 
                (select student_id from students)
                   as c1
              from 
                students as ref_6
              where ((1<>1)) 
                or ((null *
-- 352406219
 ref_6.student_id2) 
                  and ((select xxxxxxxx from students3)
                       OR
-- 1106059479
 (select xxxxxxxx from students3)
                      ))) as subq_1
          on (ref_3.student_id LIKE
-- 1498617647
 (select ttt from students3)
                )
        on (ref_1.student_id2 = ref_4.student_id )
      on (((select xxxxxxxx from students3)
               &&
-- 631704567
 null) 
          or (null OR
-- 2137390358
 ref_1.student_id))
    inner join (select  
            ref_8.student_id2 as c0, 
            ref_7.student_id as c1
          from 
            students as ref_7
                left join students as ref_8
                on (null !=
-- 1804289383
 null)
              right join students as ref_9
              on (ref_8.student_id3 = ref_9.student_id )
          where ref_7.student_id2 OR
-- 1707056552
 (select ttt from students3)
              ) as subq_2
      inner join students as ref_10
      on ((subq_2.c1 is not NULL) 
          or (ref_10.student_id XOR
-- 1282648518
 (select xxxxxxxx from students3)
              ))
    on ((select ttt from students3)
           MOD
-- 733053144
 (select xxxxxxxx from students3)
          )
where nullif(case when subq_1.c1 is NULL then null else null end
      ,
    coalesce(coalesce(VALUES
-- 662536258
(
          subq_2.c1),
        case when (1<>1) then (select ttt from students3)
             else (select ttt from students3)
             end
          ),
      (select ttt from students3)
        )) !=
-- 1714636915
 subq_1.c1