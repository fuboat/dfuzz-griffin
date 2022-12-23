WITH 
jennifer_0 AS (select distinct 
    ref_0.student_id2 as c0, 
    ref_0.student_id3 as c1, 
    ref_0.student_id3 as c2, 
    INSTR
-- 556621710
(
      case when (select ttt from students3)
             LIKE
-- 527271028
 ref_0.student_id2 then case when (select xxxxxxxx from students3)
               LIKE
-- 1143932915
 ref_0.student_id3 then ref_0.student_id3 else ref_0.student_id3 end
           else case when (select xxxxxxxx from students3)
               LIKE
-- 1143932915
 ref_0.student_id3 then ref_0.student_id3 else ref_0.student_id3 end
           end
        ,
      ref_0.student_id3) as c3, 
    11 as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id3 as c6, 
    ref_0.student_id2 as c7, 
    ref_0.student_id as c8, 
    ref_0.student_id3 as c9, 
    ref_0.student_id2 as c10, 
    ref_0.student_id as c11
  from 
    students as ref_0
  where case when (((ref_0.student_id LIKE
-- 1786055776
 ref_0.student_id) 
            and (null <>
-- 197629923
 (select ttt from students3)
                )) 
          or (ref_0.student_id3 <>
-- 727393098
 ref_0.student_id2)) 
        or (ref_0.student_id2 is NULL) then (select ttt from students3)
         else (select ttt from students3)
         end
       &
-- 466805858
 LOCATE
-- 982455411
(
      (select xxxxxxxx from students3)
        ,
      case when EXISTS (
          select  
              ref_0.student_id as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id as c2, 
              (select student_id2 from students)
                 as c3
            from 
              students3 as ref_1
            where (1<>1)) then LOG
-- 1235851172
(
          (select xxxxxxxx from students3)
            ,
          null) else LOG
-- 1235851172
(
          (select xxxxxxxx from students3)
            ,
          null) end
        )), 

jennifer_1 AS (select  
    ref_2.ttt as c0, 
    ref_2.student_id4 as c1, 
    coalesce((select xxxxxxxx from students3)
        ,
      ref_2.xxxxxxxx) as c2, 
    LAST_INSERT_ID
-- 1796563491
(
      ref_2.ttt) as c3, 
    ref_2.student_id4 as c4, 
    ref_2.student_id4 as c5, 
    case when ref_2.xxxxxxxx <
-- 157840563
 ref_2.xxxxxxxx then ref_2.student_id4 else ref_2.student_id4 end
       as c6, 
    case when ref_2.ttt is not NULL then ref_2.ttt else ref_2.ttt end
       as c7, 
    ref_2.ttt as c8
  from 
    students3 as ref_2
  where (ref_2.student_id4 XOR
-- 225627540
 ref_2.ttt) 
    and (ref_2.xxxxxxxx AND
-- 1987563924
 (select ttt from students3)
        ))
select  
    (select student_id from students)
       as c0, 
    ref_5.c7 as c1, 
    34 as c2, 
    ref_5.c7 as c3, 
    ref_5.c5 as c4, 
    coalesce(ref_5.c7,
      ref_3.c8) as c5, 
    ref_4.student_id3 as c6, 
    ref_5.c4 as c7, 
    ref_3.c3 as c8, 
    ref_4.student_id3 as c9, 
    ref_3.c4 as c10, 
    ref_3.c6 as c11, 
    ref_4.student_id as c12, 
    subq_0.c0 as c13
  from 
    jennifer_1 as ref_3
      right join students as ref_4
        left join jennifer_1 as ref_5
            inner join students3 as ref_6
            on (ref_6.student_id4 is not NULL)
          inner join (select  
                ref_7.student_id2 as c0
              from 
                students as ref_7
              where ((select ttt from students3)
                     LIKE
-- 1057256109
 null) 
                or ((select xxxxxxxx from students3)
                     =
-- 2110122439
 (select ttt from students3)
                    )) as subq_0
          on ((ref_5.c0 &
-- 176928911
 ref_6.student_id4) 
              or (ref_5.c0 LIKE
-- 527271028
 ref_5.c6))
        on (ref_5.c3 <
-- 338872657
 ref_6.ttt)
      on (ref_6.ttt ||
-- 863855284
 ref_3.c7)
  where (ref_5.c5 /
-- 1372914363
 VALUES
-- 191860517
(
        ref_5.c2)) 
    and (ref_3.c6 is not NULL)
