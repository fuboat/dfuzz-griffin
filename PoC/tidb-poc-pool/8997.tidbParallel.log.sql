select  
  subq_0.c4 as c0, 
  subq_0.c1 as c1, 
  83 as c2
from 
  (select  
        ref_8.student_id4 as c0, 
        ref_7.student_id3 as c1, 
        ref_2.student_id2 as c2, 
        ref_7.student_id3 as c3, 
        ref_5.student_id2 as c4, 
        ref_4.student_id2 as c5, 
        ref_7.student_id as c6, 
        ref_6.student_id as c7, 
        ref_7.student_id3 as c8, 
        ref_2.student_id as c9, 
        ref_4.student_id3 as c10
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_0.student_id2 <=
-- 1909757532
 (select xxxxxxxx from students3)
                    )
            right join students as ref_2
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx /
-- 1053713271
 (select xxxxxxxx from students3)
                    )
            on (ref_3.xxxxxxxx <=
-- 687579920
 ref_0.student_id2)
          left join students as ref_4
              inner join students as ref_5
              on (((ref_4.student_id3 =
-- 1948223782
 ref_4.student_id) 
                    and (((select xxxxxxxx from students3)
                           >
-- 418775270
 null) 
                      or ((null AND
-- 996947684
 (select xxxxxxxx from students3)
                            ) 
                        or (null *
-- 373768766
 (select xxxxxxxx from students3)
                            )))) 
                  or (ref_4.student_id2 is NULL))
            inner join students as ref_6
                left join students as ref_7
                on (ref_7.student_id2 >=
-- 1915554257
 ref_6.student_id3)
              inner join students3 as ref_8
              on ((1=1))
            on ((1=1))
          on (ref_8.ttt XOR
-- 236300691
 ref_7.student_id)
      where (select xxxxxxxx from students3)
           OR
-- 1956246677
 ref_6.student_id3) as subq_0
where (sha1
-- 1763382443
(
      nullif(case when (select xxxxxxxx from students3)
               /
-- 52165898
 null then JSON_LENGTH
-- 1038199319
(
            (select xxxxxxxx from students3)
              ) else JSON_LENGTH
-- 1038199319
(
            (select xxxxxxxx from students3)
              ) end
          ,
        null)) !=
-- 299872531
 subq_0.c1) 
  or (CHAR
-- 1310076445
(
      case when (select ttt from students3)
             !=
-- 1431016449
 (select ttt from students3)
             then null else null end
        ,
      null) &
-- 863351323
 VALUES
-- 1882417411
(
      subq_0.c3))